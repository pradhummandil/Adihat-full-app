import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adihat_doctor_app/view/screens/Details/Patient_details_screen.dart';
import 'package:adihat_doctor_app/view/screens/Loading_screen/loading_screen.dart';

// Phase 6.1 Modular Doctor Widgets
import '../../widgets/dashboard/today_schedule_widget.dart';
import '../../widgets/dashboard/live_queue_widget.dart';
import '../../widgets/patient/patient_search_bar.dart';
import '../../widgets/patient/patient_summary_card.dart';
import '../../widgets/consultation/consultation_workspace_sheet.dart';
import '../../widgets/consultation/clinical_decision_widget.dart';
import '../../widgets/patient/patient_timeline_widget.dart';
import '../../widgets/analytics/dashboard_analytics_widget.dart';
import '../../widgets/common/notification_center_drawer.dart';
import '../../widgets/common/smart_floating_assistant.dart';
import '../../widgets/wearables/doctor_wearable_summary_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _patientIdController = TextEditingController();
  Map<String, dynamic>? _activePatientData;

  void _navigateToPatient(String patientId) {
    if (patientId.trim().isNotEmpty) {
      Get.dialog(
        const loading_screen(),
        barrierDismissible: false,
      );

      Future.delayed(const Duration(milliseconds: 1500), () {
        Get.back(); // Close loading dialog
        Get.to(
          () => PatientDetailsScreen(
            patientId: patientId.trim().toUpperCase(),
          ),
          transition: Transition.rightToLeft,
          duration: const Duration(milliseconds: 300),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width;

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: const Color(0xffF8FCFF),
        appBar: _buildAppBar(size),
        floatingActionButton: DoctorFloatingAssistant(
          onActionSelect: (action) {
            if (action == 'prescription') {
              ConsultationWorkspaceSheet.show(
                context,
                patientId: _patientIdController.text.isNotEmpty
                    ? _patientIdController.text
                    : 'PADHE35100',
                patientName: 'Prashant Pradhan',
              );
            }
          },
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xffA1D8FF), Colors.white],
              begin: Alignment.topCenter,
              end: Alignment.center,
            ),
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.all(size * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Patient Search Bar with Recent Searches
                PatientSearchBar(
                  onSearchSubmit: (query) {
                    _patientIdController.text = query;
                    _navigateToPatient(query);
                  },
                ),
                const SizedBox(height: 14),

                // 2. Clinical Decision Support Alerts Banner
                const ClinicalDecisionWidget(patientId: 'PADHE35100'),
                const SizedBox(height: 14),

                // 3. Patient Quick Summary Card
                PatientSummaryCard(
                  patientData: const {
                    'name': 'Prashant Pradhan',
                    'patient_ID': 'PADHE35100',
                    'age': '28',
                    'gender': 'Male',
                    'bloodGroup': 'O+',
                  },
                  onOpenProfile: () => _navigateToPatient('PADHE35100'),
                ),
                const SizedBox(height: 14),
                const DoctorWearableSummaryWidget(),
                const SizedBox(height: 16),

                // Action Buttons Row (Start Consultation & RX Builder)
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff005AC4),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          ConsultationWorkspaceSheet.show(
                            context,
                            patientId: 'PADHE35100',
                            patientName: 'Prashant Pradhan',
                          );
                        },
                        icon: const Icon(Icons.edit_note, size: 20),
                        label: const Text(
                          'New Consultation',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 4. Live Appointment Queue
                LiveQueueWidget(
                  onPatientTap: (pid) => _navigateToPatient(pid),
                ),
                const SizedBox(height: 16),

                // 5. Today's Schedule Overview
                const TodayScheduleWidget(),
                const SizedBox(height: 16),

                // 6. Doctor Analytics Dashboard Chart
                const DashboardAnalyticsWidget(),
                const SizedBox(height: 16),

                // 7. Patient Medical History Timeline
                const PatientTimelineWidget(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(double size) {
    return AppBar(
      title: Row(
        children: [
          Image(
            image: const AssetImage("assets/images/dradihat_logo.png"),
            width: size / 2.3,
            errorBuilder: (ctx, err, stack) => const Text(
              'ADIHAT Doctor',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xff005AC4),
              ),
            ),
          ),
          const Spacer(),
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: size / 40, vertical: size / 180),
            decoration: BoxDecoration(
              color: const Color(0xffB2E4FF),
              border: Border.all(color: Colors.blue, width: 1.5),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey.shade300,
                  radius: size / 30,
                  child: Icon(
                    Icons.person,
                    size: size / 24,
                    color: Colors.grey.shade600,
                  ),
                ),
                SizedBox(width: size / 40),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Dr. John',
                      style: TextStyle(
                        color: Color(0xff005AC4),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      'Cardiologist',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded,
                color: Color(0xff005AC4)),
            onPressed: () => DoctorNotificationDrawer.show(context),
          ),
        ],
      ),
      backgroundColor: const Color(0xffA1D8FF),
      elevation: 0,
    );
  }

  @override
  void dispose() {
    _patientIdController.dispose();
    super.dispose();
  }
}
