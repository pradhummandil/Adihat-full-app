import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adihat/view/screens/profile/pradhumnew_myprofile.dart';
import 'package:adihat/view/widgets/common/side_bar.dart';
import '../../../viewmodels/data_controller.dart';
import '../../../utils/functions_uses.dart';
import '../../../services/patient_crud.dart';
import '../../../services/medicine_status_service.dart';
import '../voice/voice_mood_detector.dart';
import 'home_page2.dart';
import 'home_page3.dart' hide SizeConfig, style_, Color;

// Dashboard Widgets
import '../../widgets/home/sync_status_header.dart';
import '../../widgets/home/smart_greeting_widget.dart';
import '../../widgets/home/medical_alerts_widget.dart';
import '../../widgets/home/health_overview_widget.dart';
import '../../widgets/home/health_summary_card.dart';
import '../../widgets/home/interactive_health_ring_widget.dart';
import '../../widgets/home/health_trend_preview.dart';
import '../../widgets/home/timeline_widget.dart';
import '../../widgets/home/connected_ecosystem_widget.dart';
import '../../widgets/home/quick_services_widget.dart';
import '../../widgets/home/appointment_reminder_card.dart';
import '../../widgets/home/next_medicine_card.dart';
import '../../widgets/home/profile_snapshot_widget.dart';
import '../../widgets/home/recent_activity_feed.dart';
import '../../widgets/home/health_insights_widget.dart';
import '../../widgets/home/daily_motivation_widget.dart';
import '../../widgets/home/smart_floating_assistant.dart';
import '../../widgets/home/emergency_fab_widget.dart';
import '../../widgets/home/adaptive_card_wrapper.dart';
import '../../widgets/home/smart_insights_card.dart';
import '../../widgets/home/wearable_status_widget.dart';
import '../../widgets/wearables/wearable_dashboard_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Datacontroller data;
  List<Map<String, dynamic>> todaysMedications = [];
  List<Map<String, dynamic>> missedMedicines = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    data = Get.find<Datacontroller>();
    data.loadCardOrder();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      data.updateSyncStatus(true);
      final patientDatabase = PatientDatabase();

      final medications = await patientDatabase.getTodaysMedications();
      final missed = await MedicineStatusService.getMissedMedicines();

      if (mounted) {
        setState(() {
          todaysMedications = medications;
          missedMedicines = missed;
          isLoading = false;
        });

        // Recalculate dynamic health score & card priorities
        data.recalculateDynamicState(
          takenMedicines: 3,
          totalMedicines: (medications.isNotEmpty ? medications.length : 4),
          missedCount: missed.length,
          isAppointmentToday: true,
        );
      }
    } catch (e) {
      debugPrint('Error loading home page data: $e');
      if (mounted) {
        setState(() => isLoading = false);
      }
    } finally {
      data.updateSyncStatus(false);
    }
  }

  Future<void> _dismissMissedMedicine(int index) async {
    await MedicineStatusService.removeMissedMedicine(index);
    setState(() {
      missedMedicines.removeAt(index);
    });
  }

  Widget _buildCardByKey(String key, double width, double height) {
    switch (key) {
      case 'greeting':
        return const AdaptiveCardWrapper(
          key: ValueKey('greeting'),
          importance: CardImportance.normal,
          child: SmartGreetingWidget(),
        );
      case 'alerts':
        return AdaptiveCardWrapper(
          key: const ValueKey('alerts'),
          importance: missedMedicines.isNotEmpty
              ? CardImportance.critical
              : CardImportance.normal,
          child: Column(
            children: [
              const MedicalAlertsWidget(),
              if (missedMedicines.isNotEmpty)
                ...missedMedicines.asMap().entries.map((entry) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: _buildMissedMedicineCard(
                        width, height, entry.value, entry.key),
                  );
                }).toList(),
            ],
          ),
        );
      case 'overview':
        return const AdaptiveCardWrapper(
          key: ValueKey('overview'),
          child: HealthOverviewWidget(),
        );
      case 'summary':
        return const AdaptiveCardWrapper(
          key: ValueKey('summary'),
          child: HealthSummaryCard(),
        );
      case 'ring':
        return const AdaptiveCardWrapper(
          key: ValueKey('ring'),
          child: InteractiveHealthRingWidget(),
        );
      case 'trend':
        return const AdaptiveCardWrapper(
          key: ValueKey('trend'),
          child: HealthTrendPreview(),
        );
      case 'timeline':
        return const AdaptiveCardWrapper(
          key: ValueKey('timeline'),
          child: TimelineWidget(),
        );
      case 'ecosystem':
        return const AdaptiveCardWrapper(
          key: ValueKey('ecosystem'),
          child: ConnectedEcosystemWidget(),
        );
      case 'services':
        return const AdaptiveCardWrapper(
          key: ValueKey('services'),
          child: QuickServicesWidget(),
        );
      case 'appointment':
        return const AdaptiveCardWrapper(
          key: ValueKey('appointment'),
          importance: CardImportance.critical,
          child: AppointmentReminderCard(),
        );
      case 'medicine':
        return AdaptiveCardWrapper(
          key: const ValueKey('medicine'),
          child: Column(
            children: [
              NextMedicineCard(
                nextMedicine: todaysMedications.isNotEmpty
                    ? todaysMedications.first
                    : null,
              ),
              const SizedBox(height: 12),
              TodaysMedicationsSection(
                todaysMedications: todaysMedications,
                isLoading: isLoading,
              ),
            ],
          ),
        );
      case 'profile_snapshot':
        return const AdaptiveCardWrapper(
          key: ValueKey('profile_snapshot'),
          child: ProfileSnapshotWidget(),
        );
      case 'activity':
        return const AdaptiveCardWrapper(
          key: ValueKey('activity'),
          child: RecentActivityFeedWidget(),
        );
      case 'insights':
        return AdaptiveCardWrapper(
          key: const ValueKey('insights'),
          child: Column(
            children: const [
              SmartInsightsCard(),
              SizedBox(height: 12),
              HealthInsightsWidget(),
              SizedBox(height: 12),
              WearableDashboardCard(),
            ],
          ),
        );
      case 'motivation':
        return const AdaptiveCardWrapper(
          key: ValueKey('motivation'),
          child: DailyMotivationWidget(),
        );
      case 'quick_access':
        return AdaptiveCardWrapper(
          key: const ValueKey('quick_access'),
          child: Column(
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade700,
                  padding: const EdgeInsets.symmetric(
                      vertical: 12, horizontal: 20),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => VoiceMoodDetector()),
                  );
                },
                icon: const Icon(Icons.mic, color: Colors.white),
                label: Text(
                  "Voice Mood Detector",
                  style: style_(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: width * 0.045,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const WearableStatusWidget(),
              const SizedBox(height: 16),
              const QuickAccessSection(),
            ],
          ),
        );
      default:
        return SizedBox.shrink(key: ValueKey(key));
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    double width = SizeConfig.screenWidth;
    double height = SizeConfig.screenHeight;

    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: const Color(0xFFF7FFEE),
        appBar: _buildAppBar(width, height),
        drawer: const CustomSideBar(),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: const [
            SmartFloatingAssistant(),
            SizedBox(height: 10),
            EmergencyFabWidget(),
          ],
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xffD7F3B8), Color(0xffffffff)],
              begin: Alignment.topCenter,
              end: Alignment.center,
            ),
          ),
          child: RefreshIndicator(
            onRefresh: _loadData,
            color: const Color(0xFF16833D),
            child: Obx(() {
              final keys = data.cardOrder;
              return ReorderableListView.builder(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.04,
                  vertical: height * 0.01,
                ),
                physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                header: Column(
                  children: [
                    const SyncStatusHeader(),
                    SizedBox(height: height * 0.015),
                  ],
                ),
                footer: SizedBox(height: width * 0.4),
                itemCount: keys.length,
                onReorder: (oldIndex, newIndex) {
                  if (newIndex > oldIndex) newIndex -= 1;
                  final item = keys.removeAt(oldIndex);
                  keys.insert(newIndex, item);
                  data.saveCardOrder(keys);
                },
                itemBuilder: (context, index) {
                  final cardKey = keys[index];
                  return Container(
                    key: ValueKey(cardKey),
                    child: _buildCardByKey(cardKey, width, height),
                  );
                },
              );
            }),
          ),
        ),
      ),
    );
  }

  Widget _buildMissedMedicineCard(
      double width, double height, Map<String, dynamic> medicine, int index) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(width * 0.067),
      ),
      elevation: 5,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: width * 0.035,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.067),
          gradient: const LinearGradient(
            colors: [
              Color(0xffFFCBCB),
              Color(0xffFFE6D1),
              Color(0xffFFDDC0),
              Color(0xffFFDCDC),
              Color(0xffFFCBCB),
            ],
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.notifications_none,
                      color: const Color(0xffA00000),
                      size: width * 0.063,
                    ),
                    SizedBox(width: width * 0.004),
                    Text(
                      "Missed Medicine:",
                      style: style_(
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontSize: width * 0.04,
                      ),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () => _dismissMissedMedicine(index),
                  child: Icon(
                    Icons.close,
                    color: const Color(0xff820707),
                    size: width * 0.063,
                  ),
                ),
              ],
            ),
            SizedBox(height: width * 0.03),
            Text(
              "You missed your ${medicine['time'].toLowerCase()} ${medicine['timing'].toLowerCase()} medicine: ${medicine['medicine']}.\nPlease take care next time.\n -your health matters 💚.",
              textAlign: TextAlign.left,
              style: style_(
                fontSize: width * 0.04,
                fontWeight: FontWeight.w700,
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(double width, double height) {
    return AppBar(
      automaticallyImplyLeading: true,
      backgroundColor: const Color(0xFFD7F3B8),
      elevation: 0,
      titleSpacing: -10,
      title: Row(
        children: [
          Image.asset(
            'assets/images/adihatlogo.png',
            height: width * 0.13,
            width: width * 0.14,
            errorBuilder: (context, error, stackTrace) => Container(
              height: width * 0.12,
              width: width * 0.12,
              decoration: BoxDecoration(
                color: Colors.green.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.local_hospital,
                  color: Colors.green, size: 24),
            ),
          ),
          SizedBox(width: width * 0.01),
          Text(
            'Adihat',
            style: style_(
              color: const Color(0xFF005014),
              fontWeight: FontWeight.w900,
              fontSize: width * 0.06,
            ),
          ),
        ],
      ),
      actions: [
        GestureDetector(
          onTap: () => Get.to(() => MyProfilePage(),
              transition: Transition.rightToLeft,
              duration: const Duration(milliseconds: 300)),
          child: Container(
            height: width * 0.11,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFE8FAE7),
              border: Border.all(color: const Color(0xFF97DF4B), width: 1),
              borderRadius: BorderRadius.circular(50),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: width * 0.03,
                  backgroundColor: Colors.white,
                  child: const Icon(Icons.person,
                      color: Color(0XFF005014), size: 16),
                ),
                const SizedBox(width: 6),
                Obx(() => Text(
                      data.patient_ID.value.isNotEmpty
                          ? data.patient_ID.value
                          : 'PADHE35100',
                      style: style_(
                        color: const Color(0xFF005014),
                        fontWeight: FontWeight.w900,
                        fontSize: width * 0.032,
                      ),
                    )),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
