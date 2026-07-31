import 'package:flutter/material.dart';
import '../../widgets/appointments/patient_appointment_timeline.dart';
import '../../../services/appointment_service.dart';

class AppointmentPage extends StatefulWidget {
  const AppointmentPage({super.key});

  @override
  State<AppointmentPage> createState() => _AppointmentPageState();
}

class _AppointmentPageState extends State<AppointmentPage> {
  final String _patientId = 'PADHE35100';

  void _bookDoctorAppointment(BuildContext context, String doctorName, String specialty) async {
    final record = AppointmentRecord(
      appointmentId: 'APT-${DateTime.now().millisecondsSinceEpoch}',
      patientId: _patientId,
      patientName: 'Prashant Pradhan',
      doctorId: 'DOC-101',
      doctorName: doctorName,
      specialty: specialty,
      hospitalName: 'ADIHAT Central Hospital',
      date: 'Today',
      timeSlot: '11:30 AM',
      consultationType: 'Physical',
      symptoms: 'Routine Consultation & Prescription Review',
      status: 'Pending',
    );

    final success = await AppointmentService.bookAppointment(record);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success
              ? 'Appointment request sent to $doctorName! 📅'
              : 'Failed to book appointment.'),
          backgroundColor: success ? const Color(0xFF16833D) : Colors.red.shade700,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F8E0),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF0F8E0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Doctor Consultations & Appointments',
          style: TextStyle(
            color: Color(0xFF005014),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Live Firestore Appointment Timeline
            PatientAppointmentTimeline(patientId: _patientId),
            const SizedBox(height: 20),
            const Text(
              'Available Doctors for Consultation',
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF005014),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            AppointmentCard(
              doctorName: 'Dr. John',
              specialty: 'Cardiologist',
              nextAppointment: 'Available Today (11:30 AM)',
              lastVisited: '15 June, 2025',
              onBookTap: () => _bookDoctorAppointment(context, 'Dr. John', 'Cardiologist'),
            ),
            const SizedBox(height: 14),
            AppointmentCard(
              doctorName: 'Dr. Anshika Gupta',
              specialty: 'General Physician',
              nextAppointment: 'Available Tomorrow (10:00 AM)',
              lastVisited: '18 July, 2025',
              onBookTap: () => _bookDoctorAppointment(context, 'Dr. Anshika Gupta', 'General Physician'),
            ),
          ],
        ),
      ),
    );
  }
}

class AppointmentCard extends StatelessWidget {
  final String doctorName;
  final String specialty;
  final String nextAppointment;
  final String lastVisited;
  final VoidCallback onBookTap;

  const AppointmentCard({
    super.key,
    required this.doctorName,
    required this.specialty,
    required this.nextAppointment,
    required this.lastVisited,
    required this.onBookTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD6F5D6)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF16833D).withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset(
                  'assets/images/doctor_image.jpeg',
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.person, color: Color(0xFF16833D)),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctorName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF005014),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    specialty,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF6FFF6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFE0F0E0)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  nextAppointment,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF16833D),
                  ),
                ),
                Text(
                  'Last Visited: $lastVisited',
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onBookTap,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF16833D),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.calendar_month, color: Colors.white, size: 18),
              label: const Text(
                'Book Consultation Now',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
