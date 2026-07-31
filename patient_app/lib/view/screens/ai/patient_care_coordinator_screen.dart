import 'package:flutter/material.dart';
import 'package:adihat_shared_package/shared_package.dart';

class PatientCareCoordinatorScreen extends StatefulWidget {
  final String patientId;

  const PatientCareCoordinatorScreen({
    super.key,
    this.patientId = 'PADHE35100',
  });

  @override
  State<PatientCareCoordinatorScreen> createState() => _PatientCareCoordinatorScreenState();
}

class _PatientCareCoordinatorScreenState extends State<PatientCareCoordinatorScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  CareCoordinatorSummary? _summary;
  bool _isLoading = true;
  String _selectedCategory = 'all';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadCarePlan();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadCarePlan() async {
    setState(() => _isLoading = true);
    final summary = await AiCareCoordinator.generateDailyPlan(widget.patientId);
    if (mounted) {
      setState(() {
        _summary = summary;
        _isLoading = false;
      });
    }
  }

  void _toggleItem(String itemId) {
    if (_summary == null) return;
    setState(() {
      _summary = AiCareCoordinator.togglePlanItemCompletion(_summary!, itemId);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task status updated! AI Care score recalculated.'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _logWater(int amountMl) {
    if (_summary == null) return;
    setState(() {
      _summary = AiCareCoordinator.logHydration(_summary!, amountMl);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Logged +$amountMl mL of hydration!'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF0284C7),
      ),
    );
  }

  Future<void> _sendTestNotification() async {
    await AiCareCoordinator.sendPersonalizedNotification(
      patientId: widget.patientId,
      title: 'Hydration & Medicine Reminder',
      message: 'Take Amlodipine 5mg with a glass of water to meet your daily target.',
    );
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Personalized notification sent!'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'AI Care Coordinator',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF16833D),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active, color: Colors.white),
            tooltip: 'Send Personal AI Reminder',
            onPressed: _sendTestNotification,
          ),
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            tooltip: 'Refresh AI Plan',
            onPressed: _loadCarePlan,
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 12),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'Daily Plan'),
            Tab(text: 'Reminders'),
            Tab(text: 'Diet & Exercise'),
            Tab(text: 'Sleep & Stress'),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFF16833D)))
          : _summary == null
              ? const Center(child: Text('Failed to load care plan'))
              : TabBarView(
                  controller: _tabController,
                  children: [
                    _buildOverviewTab(),
                    _buildRemindersTab(),
                    _buildDietAndExerciseTab(),
                    _buildSleepAndStressTab(),
                  ],
                ),
    );
  }

  Widget _buildOverviewTab() {
    final summary = _summary!;
    final totalItems = summary.todayHealthPlan.length;
    final completedItems = summary.todayHealthPlan.where((i) => i.isCompleted).length;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // AI Header Card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF16833D), Color(0xFF0F5A29)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF16833D).withValues(alpha: 0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.smart_toy_outlined, color: Colors.white, size: 28),
                      SizedBox(width: 8),
                      Text(
                        'PERSONALIZED CARE PLAN',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 0.8),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Patient #${summary.patientId}',
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Adherence Score', style: TextStyle(color: Colors.white70, fontSize: 12)),
                      const SizedBox(height: 2),
                      Text(
                        '${summary.healthPlanComplianceScore}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 32),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('$completedItems of $totalItems Tasks', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text(
                        completedItems == totalItems ? '🎉 Plan Completed!' : 'Keep going for optimal health',
                        style: const TextStyle(color: Colors.greenAccent, fontSize: 11, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: summary.healthPlanComplianceScore / 100,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.greenAccent),
                  minHeight: 8,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Hydration Widget Banner
        _buildHydrationWidget(),

        const SizedBox(height: 20),

        // Filter chips
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Today Schedule', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip('All', 'all'),
                  _buildFilterChip('Medicine', 'medicine'),
                  _buildFilterChip('Labs', 'lab'),
                  _buildFilterChip('Doctors', 'follow_up'),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        ..._getFilteredItems().map((item) => _buildScheduleCard(item)),
      ],
    );
  }

  List<DailyHealthPlanItem> _getFilteredItems() {
    if (_selectedCategory == 'all') return _summary!.todayHealthPlan;
    return _summary!.todayHealthPlan.where((item) => item.category == _selectedCategory).toList();
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedCategory == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedCategory = value),
      child: Container(
        margin: const EdgeInsets.only(left: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF16833D) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildScheduleCard(DailyHealthPlanItem item) {
    Color categoryColor;
    IconData categoryIcon;
    switch (item.category) {
      case 'medicine':
        categoryColor = const Color(0xFF0284C7);
        categoryIcon = Icons.medication;
        break;
      case 'lab':
        categoryColor = const Color(0xFFD97706);
        categoryIcon = Icons.science;
        break;
      case 'follow_up':
        categoryColor = const Color(0xFF7C3AED);
        categoryIcon = Icons.person;
        break;
      case 'exercise':
        categoryColor = const Color(0xFF16A34A);
        categoryIcon = Icons.directions_run;
        break;
      case 'hydration':
        categoryColor = const Color(0xFF0EA5E9);
        categoryIcon = Icons.water_drop;
        break;
      case 'sleep':
        categoryColor = const Color(0xFF4F46E5);
        categoryIcon = Icons.bedtime;
        break;
      case 'stress':
        categoryColor = const Color(0xFFE11D48);
        categoryIcon = Icons.self_improvement;
        break;
      default:
        categoryColor = const Color(0xFF64748B);
        categoryIcon = Icons.task;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: item.isCompleted ? Colors.green.withValues(alpha: 0.3) : Colors.grey.shade200,
          width: item.isCompleted ? 1.5 : 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => _toggleItem(item.itemId),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: item.isCompleted ? Colors.green : Colors.transparent,
                  border: Border.all(
                    color: item.isCompleted ? Colors.green : Colors.grey.shade400,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.check,
                  size: 16,
                  color: item.isCompleted ? Colors.white : Colors.transparent,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      decoration: item.isCompleted ? TextDecoration.lineThrough : null,
                      color: item.isCompleted ? Colors.grey : const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: categoryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(categoryIcon, size: 12, color: categoryColor),
                            const SizedBox(width: 4),
                            Text(
                              item.category.toUpperCase(),
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: categoryColor),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '🕒 ${item.scheduledTime}',
                        style: const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                  if (item.description != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      item.description!,
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ],
              ),
            ),
            if (item.priority == 'high')
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: const Text('HIGH', style: TextStyle(color: Colors.red, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHydrationWidget() {
    final h = _summary!.hydrationTracker;
    final progress = (h.loggedMl / h.targetMl).clamp(0.0, 1.0);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF0EA5E9).withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0EA5E9).withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                  Icon(Icons.water_drop, color: Color(0xFF0EA5E9)),
                  SizedBox(width: 8),
                  Text('HYDRATION TRACKER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF0EA5E9))),
                ],
              ),
              Text('${h.loggedMl} / ${h.targetMl} mL', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: const Color(0xFFE0F2FE),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF0EA5E9)),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Remaining: ${h.remainingMl} mL',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
              Row(
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF0EA5E9),
                      side: const BorderSide(color: Color(0xFF0EA5E9)),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => _logWater(250),
                    icon: const Icon(Icons.add, size: 14),
                    label: const Text('+250 mL', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0EA5E9),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: () => _logWater(500),
                    icon: const Icon(Icons.add, size: 14),
                    label: const Text('+500 mL', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRemindersTab() {
    final summary = _summary!;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Medicine Reminders', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
        const SizedBox(height: 8),
        ...summary.medicineReminders.map((m) => _buildScheduleCard(m)),

        const SizedBox(height: 20),
        const Text('Lab & Diagnostic Checks', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
        const SizedBox(height: 8),
        ...summary.labReminders.map((l) => _buildScheduleCard(l)),

        const SizedBox(height: 20),
        const Text('Doctor Follow-ups', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E293B))),
        const SizedBox(height: 8),
        ...summary.doctorFollowUps.map((d) => _buildScheduleCard(d)),
      ],
    );
  }

  Widget _buildDietAndExerciseTab() {
    final summary = _summary!;
    final diet = summary.dietPlan;
    final ex = summary.exercisePlan;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Diet Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.restaurant_menu, color: Colors.orange),
                  SizedBox(width: 8),
                  Text('AI DIET PLAN', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.orange)),
                ],
              ),
              const SizedBox(height: 10),
              Text(diet.planName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text('Target Calories: ${diet.targetCalories} kcal/day • Sodium: ${diet.sodiumLimit}', style: const TextStyle(color: Colors.black54, fontSize: 12)),
              const Divider(height: 20),
              const Text('Recommended Meals Today:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 6),
              ...diet.recommendedMeals.map((meal) => Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline, size: 14, color: Colors.orange),
                        const SizedBox(width: 6),
                        Expanded(child: Text(meal, style: const TextStyle(fontSize: 12))),
                      ],
                    ),
                  )),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Exercise Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.directions_run, color: Colors.green),
                  SizedBox(width: 8),
                  Text('AI EXERCISE PLAN', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.green)),
                ],
              ),
              const SizedBox(height: 10),
              Text(ex.activityType, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 4),
              Text('Duration Target: ${ex.targetDurationMinutes} min • Zone: ${ex.heartRateZone}', style: const TextStyle(color: Colors.black54, fontSize: 12)),
              const SizedBox(height: 4),
              Text('Estimated Calorie Burn: ~${ex.estimatedCalorieBurn} kcal', style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSleepAndStressTab() {
    final summary = _summary!;
    final sleep = summary.sleepPlan;
    final stress = summary.stressProtocol;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Sleep Optimization Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFF4F46E5).withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.bedtime, color: Color(0xFF4F46E5)),
                      SizedBox(width: 8),
                      Text('SLEEP OPTIMIZATION', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF4F46E5))),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFEEF2FF), borderRadius: BorderRadius.circular(8)),
                    child: Text('Score: ${sleep.sleepScore}/100', style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold, fontSize: 11)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      const Text('Target Bedtime', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const SizedBox(height: 2),
                      Text(sleep.targetBedtime, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  Column(
                    children: [
                      const Text('Target Wake Time', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const SizedBox(height: 2),
                      Text(sleep.targetWakeTime, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                    ],
                  ),
                  Column(
                    children: [
                      const Text('Goal Hours', style: TextStyle(fontSize: 11, color: Colors.grey)),
                      const SizedBox(height: 2),
                      Text('${sleep.targetDurationHours}h', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF4F46E5))),
                    ],
                  ),
                ],
              ),
              const Divider(height: 20),
              Text('AI Tip: ${sleep.sleepHygieneTip}', style: const TextStyle(fontSize: 12, color: Colors.black87, fontStyle: FontStyle.italic)),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // Stress Management Protocol Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE11D48).withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.self_improvement, color: Color(0xFFE11D48)),
                      SizedBox(width: 8),
                      Text('STRESS MANAGEMENT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFFE11D48))),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(color: const Color(0xFFFFE4E6), borderRadius: BorderRadius.circular(8)),
                    child: Text('Level: ${stress.stressIndexLevel}', style: const TextStyle(color: Color(0xFFE11D48), fontWeight: FontWeight.bold, fontSize: 11)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(stress.protocolTitle, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 4),
              Text('Recommended Time: ${stress.recommendedTime} (${stress.durationMinutes} min session)', style: const TextStyle(fontSize: 12, color: Colors.black54)),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE11D48),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () {
                    setState(() {
                      _summary = _summary!.copyWith(
                        stressProtocol: stress.copyWith(isCompleted: !stress.isCompleted),
                      );
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(stress.isCompleted ? 'Guided breathing session reset.' : '🎉 Completed 10-Minute Guided Breathing session!'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  icon: Icon(stress.isCompleted ? Icons.check_circle : Icons.play_arrow),
                  label: Text(stress.isCompleted ? 'Completed Session' : 'Start 10-Min Guided Session'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
