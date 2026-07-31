import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/functions_uses.dart';
import '../../screens/appointments/appointment_page.dart';
import '../../screens/medicine/my_medicine.dart';
import '../../screens/emergency/emergency.dart';
import '../../screens/chat/ai_chat_screen.dart';

class DashboardSearchSheet extends StatefulWidget {
  const DashboardSearchSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFFF7FFEE),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) => const DashboardSearchSheet(),
    );
  }

  @override
  State<DashboardSearchSheet> createState() => _DashboardSearchSheetState();
}

class _DashboardSearchSheetState extends State<DashboardSearchSheet> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<Map<String, dynamic>> _allSearchItems = [
    {
      'title': 'Amlodipine 5mg',
      'category': 'Medicine',
      'detail': 'Daily Morning Dosage',
      'icon': Icons.medication_rounded,
      'color': Color(0xFF16833D),
      'onTap': () => Get.to(() => const MyMedicinePage()),
    },
    {
      'title': 'Metformin 500mg',
      'category': 'Medicine',
      'detail': 'Daily Evening Dosage',
      'icon': Icons.medication_rounded,
      'color': Color(0xFF16833D),
      'onTap': () => Get.to(() => const MyMedicinePage()),
    },
    {
      'title': 'Dr. Anshika Gupta',
      'category': 'Doctor',
      'detail': 'Cardiologist • Consultation',
      'icon': Icons.person_rounded,
      'color': Color(0xFF005014),
      'onTap': () => Get.to(() => const AppointmentPage()),
    },
    {
      'title': 'City Care Hospital',
      'category': 'Hospital',
      'detail': 'Emergency Center',
      'icon': Icons.local_hospital_rounded,
      'color': Colors.teal,
      'onTap': () => Get.to(() => const EmergencyPage()),
    },
    {
      'title': 'Blood Glucose Report',
      'category': 'Lab Report',
      'detail': 'Uploaded 15 June 2025',
      'icon': Icons.science_rounded,
      'color': Colors.indigo,
      'onTap': () => Get.to(() => const AiPage()),
    },
    {
      'title': 'Emergency SOS Contacts',
      'category': 'Emergency',
      'detail': 'Primary Contact Dialing',
      'icon': Icons.warning_amber_rounded,
      'color': Colors.red.shade700,
      'onTap': () => Get.to(() => const EmergencyPage()),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.95;

    final results = _query.isEmpty
        ? _allSearchItems
        : _allSearchItems
            .where((item) =>
                item['title'].toLowerCase().contains(_query.toLowerCase()) ||
                item['category'].toLowerCase().contains(_query.toLowerCase()) ||
                item['detail'].toLowerCase().contains(_query.toLowerCase()))
            .toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: EdgeInsets.all(width * 0.05),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Search input field
          TextField(
            controller: _searchController,
            onChanged: (val) => setState(() => _query = val),
            style: style_(fontSize: 15, fontWeight: FontWeight.w600),
            decoration: InputDecoration(
              hintText: 'Search medicines, doctors, reports...',
              hintStyle: style_(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade500,
              ),
              prefixIcon:
                  const Icon(Icons.search_rounded, color: Color(0xFF16833D)),
              suffixIcon: _query.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear_rounded),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Color(0xFFC2E96A)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Color(0xFFC2E96A)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(20),
                borderSide: const BorderSide(color: Color(0xFF16833D), width: 1.5),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Search Results (${results.length})',
            style: style_(
              fontSize: width * 0.035,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF005014),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off_rounded,
                            color: Colors.grey.shade400, size: 48),
                        const SizedBox(height: 8),
                        Text(
                          'No matching results found',
                          style: style_(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    physics: const BouncingScrollPhysics(),
                    itemCount: results.length,
                    separatorBuilder: (ctx, i) => const Divider(height: 12),
                    itemBuilder: (ctx, i) {
                      final item = results[i];
                      return ListTile(
                        onTap: () {
                          Navigator.pop(ctx);
                          (item['onTap'] as VoidCallback)();
                        },
                        leading: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: (item['color'] as Color).withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(item['icon'] as IconData,
                              color: item['color'] as Color, size: 20),
                        ),
                        title: Text(
                          item['title'],
                          style: style_(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF005014),
                          ),
                        ),
                        subtitle: Text(
                          '${item['category']} • ${item['detail']}',
                          style: style_(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey.shade600,
                          ),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios_rounded,
                            size: 14, color: Colors.grey),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
