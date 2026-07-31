import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/foundation.dart';
import 'package:adihat/services/user_session.dart';
import 'package:adihat/services/medicine_status_service.dart';
import 'package:adihat/viewmodels/data_controller.dart';
import 'package:get/get.dart';

class PatientDatabase {
  final data = Get.find<Datacontroller>();
  late String pid = data.patient_ID.value;

  /// Save complete patient profile to Firestore and local storage
  Future<bool> savePatientProfile(Map<String, dynamic> profileData) async {
    try {
      // Ensure we have the current patient ID
      pid = data.patient_ID.value;

      if (pid.isEmpty) {
        debugPrint('Error: Patient ID is empty');
        return false;
      }

      // Add metadata

      profileData['savedAt'] = FieldValue.serverTimestamp();
      profileData['lastModified'] = DateTime.now().toIso8601String();

      // Save to Firestore
      await FirebaseFirestore.instance
          .collection('patients')
          .doc(pid)
          .set(profileData, SetOptions(merge: true));

      // Save to local storage
      await UserSession.saveProfileData(profileData);

      debugPrint(
          'Patient profile saved successfully to both Firestore and local storage');
      return true;
    } catch (e) {
      debugPrint('Error saving patient profile: $e');
      return false;
    }
  }

  /// Fetch patient profile with fallback to local storage
  Future<Map<String, dynamic>?> getPatientProfile() async {
    try {
      pid = data.patient_ID.value;

      if (pid.isEmpty) {
        debugPrint('Error: Patient ID is empty');
        return await UserSession.getLocalProfileData();
      }

      // Try to get from Firestore first
      DocumentSnapshot doc = await FirebaseFirestore.instance
          .collection('patients')
          .doc(pid)
          .get();

      if (doc.exists) {
        Map<String, dynamic> firestoreData = doc.data() as Map<String, dynamic>;

        // Save to local storage for offline access
        await UserSession.saveProfileData(firestoreData);

        return firestoreData;
      } else {
        // Fallback to local storage
        debugPrint('No Firestore data found, using local storage');
        return await UserSession.getLocalProfileData();
      }
    } catch (e) {
      debugPrint(
          'Error getting patient profile from Firestore, trying local storage: $e');

      // Fallback to local storage
      return await UserSession.getLocalProfileData();
    }
  }

  /// Update specific fields in patient profile
  Future<bool> updatePatientProfile(Map<String, dynamic> updatedData) async {
    try {
      pid = data.patient_ID.value;

      if (pid.isEmpty) {
        debugPrint('Error: Patient ID is empty');
        return false;
      }

      updatedData['lastModified'] = DateTime.now().toIso8601String();

      // Update Firestore

      await FirebaseFirestore.instance
          .collection('patients')
          .doc(pid)
          .set(updatedData, SetOptions(merge: true));

      // Update local storage
      Map<String, dynamic>? currentData =
          await UserSession.getLocalProfileData();
      if (currentData != null) {
        // Deep merge the updated data
        _deepMerge(currentData, updatedData);
        await UserSession.saveProfileData(currentData);
      } else {
        // If no current data, save the updated data as new
        await UserSession.saveProfileData(updatedData);
      }

      return true;
    } catch (e) {
      debugPrint('Error updating patient profile: $e');
      return false;
    }
  }

  /// Helper method to deep merge maps
  void _deepMerge(Map<String, dynamic> target, Map<String, dynamic> source) {
    source.forEach((key, value) {
      if (value is Map<String, dynamic> &&
          target[key] is Map<String, dynamic>) {
        _deepMerge(target[key], value);
      } else {
        target[key] = value;
      }
    });
  }

  /// Delete patient profile document from Firestore and local storage
  Future<bool> deletePatientProfile() async {
    try {
      pid = data.patient_ID.value;

      if (pid.isEmpty) {
        debugPrint('Error: Patient ID is empty');
        return false;
      }

      await FirebaseFirestore.instance.collection('patients').doc(pid).delete();
      await UserSession.clearUserSession();

      return true;
    } catch (e) {
      debugPrint('Error deleting patient profile: $e');
      return false;
    }
  }

  /// Get emergency contacts from profile data
  Future<List<Map<String, dynamic>>> getEmergencyContacts() async {
    try {
      final data = await getPatientProfile();
      if (data != null && data['emergencyContacts'] != null) {
        return List<Map<String, dynamic>>.from(data['emergencyContacts']);
      }
      return [];
    } catch (e) {
      debugPrint('Error getting emergency contacts: $e');
      return [];
    }
  }

  /// Get all medicines from all diseases
  Future<List<Map<String, dynamic>>> getAllMedicines() async {
    try {
      final data = await getPatientProfile();
      if (data != null && data['diseases'] != null) {
        List<Map<String, dynamic>> allMedicines = [];
        for (var disease in data['diseases']) {
          String diseaseName = disease['name'] ?? 'Unknown Disease';
          if (disease['medicines'] != null) {
            for (var medicine in disease['medicines']) {
              allMedicines.add({
                'name': medicine['name'] ?? 'Unknown Medicine',
                'quantity': medicine['quantity'] ?? '1',
                'disease': diseaseName,
                'timing': medicine['timing'] ?? {},
              });
            }
          }
        }
        return allMedicines;
      }
      return [];
    } catch (e) {
      debugPrint('Error getting all medicines: $e');
      return [];
    }
  }

  /// Get today's medications with automatic status updates
  Future<List<Map<String, dynamic>>> getTodaysMedications() async {
    try {
      final allMedicines = await getAllMedicines();
      final todaysMedications = <Map<String, dynamic>>[];

      final today = DateTime.now();
      final todayString =
          '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

      // Cache status per time-of-day + beforeMeal/afterMeal (behavior inputs)
      // Keyed in-memory during this method execution only.
      final cache = <String, String>{};

      // Avoid duplicate writes for the same (medicine+time+timingLabel+date)
      // within this execution.
      final missedKeySet = <String>{};

      String getStatus(String timeOfDay, bool beforeMeal) {
        final cacheKey = '${timeOfDay}_${beforeMeal ? 1 : 0}';
        final cached = cache[cacheKey];
        if (cached != null) return cached;

        final status = (timeOfDay == 'morning')
            ? MedicineStatusService.getMedicineStatus({'morning': true})
            : (timeOfDay == 'afternoon')
                ? MedicineStatusService.getMedicineStatus({'afternoon': true})
                : MedicineStatusService.getMedicineStatus({'evening': true});

        cache[cacheKey] = status;
        return status;
      }

      for (final medicine in allMedicines) {
        final timing = (medicine['timing'] is Map)
            ? (medicine['timing'] as Map<String, dynamic>)
            : <String, dynamic>{};

        final isBeforeMeal = timing['beforeMeal'] == true;
        final timingLabel = isBeforeMeal ? 'Before Meal' : 'After Meal';

        // Check if medicine should be taken in morning
        if (timing['morning'] == true) {
          final status = getStatus('morning', isBeforeMeal);

          final morningMedicine = <String, dynamic>{
            'time': 'Morning',
            'timing': timingLabel,
            'medicine': '${medicine['name']} — ${medicine['quantity']}',
            'disease': medicine['disease'],
            'status': status,
            'takenTime': '',
            'date': todayString,
          };
          todaysMedications.add(morningMedicine);

          if (status == 'missed') {
            final writeKey =
                'Morning_${timingLabel}_${todayString}_${medicine['name']}_${medicine['quantity']}';
            if (missedKeySet.add(writeKey)) {
              await MedicineStatusService.addMissedMedicine(morningMedicine);
            }
          }
        }

        // Check if medicine should be taken in afternoon
        if (timing['afternoon'] == true) {
          final status = getStatus('afternoon', isBeforeMeal);

          final afternoonMedicine = <String, dynamic>{
            'time': 'Afternoon',
            'timing': timingLabel,
            'medicine': '${medicine['name']} — ${medicine['quantity']}',
            'disease': medicine['disease'],
            'status': status,
            'takenTime': '',
            'date': todayString,
          };
          todaysMedications.add(afternoonMedicine);

          if (status == 'missed') {
            final writeKey =
                'Afternoon_${timingLabel}_${todayString}_${medicine['name']}_${medicine['quantity']}';
            if (missedKeySet.add(writeKey)) {
              await MedicineStatusService.addMissedMedicine(afternoonMedicine);
            }
          }
        }

        // Check if medicine should be taken in evening
        if (timing['evening'] == true) {
          final status = getStatus('evening', isBeforeMeal);

          final eveningMedicine = <String, dynamic>{
            'time': 'Evening',
            'timing': timingLabel,
            'medicine': '${medicine['name']} — ${medicine['quantity']}',
            'disease': medicine['disease'],
            'status': status,
            'takenTime': '',
            'date': todayString,
          };
          todaysMedications.add(eveningMedicine);

          if (status == 'missed') {
            final writeKey =
                'Evening_${timingLabel}_${todayString}_${medicine['name']}_${medicine['quantity']}';
            if (missedKeySet.add(writeKey)) {
              await MedicineStatusService.addMissedMedicine(eveningMedicine);
            }
          }
        }
      }

      return todaysMedications;
    } catch (e) {
      debugPrint('Error getting today\'s medications: $e');
      return [];
    }
  }
}
