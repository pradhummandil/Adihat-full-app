import 'medical_history.dart';
import 'clinical_profile.dart';
import 'allergy_profile.dart';
import 'problem_list.dart';
import 'family_history.dart';
import 'social_history.dart';

class LongitudinalEhrRecord {
  final String ehrId;
  final String patientId; // PADHxxxxxx
  final ClinicalProfile? clinicalProfile;
  final List<MedicalHistoryItem> medicalHistory;
  final List<AllergyItem> allergies;
  final List<ProblemListItem> problemList;
  final List<FamilyHistoryItem> familyHistory;
  final SocialHistory? socialHistory;
  final DateTime lastUpdated;

  LongitudinalEhrRecord({
    required this.ehrId,
    required this.patientId,
    this.clinicalProfile,
    this.medicalHistory = const [],
    this.allergies = const [],
    this.problemList = const [],
    this.familyHistory = const [],
    this.socialHistory,
    required this.lastUpdated,
  });

  Map<String, dynamic> toJson() => {
        'ehrId': ehrId,
        'patientId': patientId,
        'clinicalProfile': clinicalProfile?.toJson(),
        'medicalHistory': medicalHistory.map((e) => e.toJson()).toList(),
        'allergies': allergies.map((e) => e.toJson()).toList(),
        'problemList': problemList.map((e) => e.toJson()).toList(),
        'familyHistory': familyHistory.map((e) => e.toJson()).toList(),
        'socialHistory': socialHistory?.toJson(),
        'lastUpdated': lastUpdated.toIso8601String(),
      };
}
