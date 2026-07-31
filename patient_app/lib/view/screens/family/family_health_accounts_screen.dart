import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adihat_shared_package/shared_package.dart';

class FamilyHealthAccountsScreen extends StatefulWidget {
  const FamilyHealthAccountsScreen({Key? key}) : super(key: key);

  @override
  State<FamilyHealthAccountsScreen> createState() => _FamilyHealthAccountsScreenState();
}

class _FamilyHealthAccountsScreenState extends State<FamilyHealthAccountsScreen> {
  String _activeMemberId = 'PADHE35100';

  final List<Map<String, dynamic>> _familyMembers = [
    {
      'id': 'PADHE35100',
      'name': 'Prashant Pradhan',
      'relation': 'Self (Account Owner)',
      'age': 30,
      'blood': 'O+',
      'permissions': 'FULL_ACCESS',
      'icon': Icons.person,
    },
    {
      'id': 'PADH77102',
      'name': 'Sunita Pradhan',
      'relation': 'Mother (Parent)',
      'age': 58,
      'blood': 'B+',
      'permissions': 'GUARDIAN_FULL',
      'icon': Icons.face_3,
    },
    {
      'id': 'PADH88214',
      'name': 'Aarav Pradhan',
      'relation': 'Son (Child Dependent)',
      'age': 6,
      'blood': 'O+',
      'permissions': 'GUARDIAN_FULL',
      'icon': Icons.child_care,
    },
  ];

  void _switchProfile(String id, String name) {
    setState(() => _activeMemberId = id);
    FamilyAccountsManager.switchActiveProfile(id);

    Get.snackbar(
      'Switched Active Profile',
      'Now managing health records for $name ($id).',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void _addFamilyMember() {
    Get.snackbar(
      'Add Family Member',
      'Link a parent, child, spouse, or dependent sub-account.',
      backgroundColor: const Color(0xFF16833D),
      colorText: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Family Health Accounts'),
        backgroundColor: const Color(0xFF16833D),
        actions: [
          IconButton(icon: const Icon(Icons.person_add), onPressed: _addFamilyMember),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Active Switcher Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF16833D).withOpacity(0.08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF16833D).withOpacity(0.2)),
            ),
            child: const Row(
              children: [
                Icon(Icons.family_restroom, color: Color(0xFF16833D), size: 32),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Unified Family Health Care', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      SizedBox(height: 2),
                      Text('Manage appointments, prescriptions, and lab reports across all family members', style: TextStyle(color: Colors.black54, fontSize: 11)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          const Text('Family Profiles & Sub-Accounts', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 12),

          ..._familyMembers.map((member) => _buildMemberTile(member)).toList(),
        ],
      ),
    );
  }

  Widget _buildMemberTile(Map<String, dynamic> member) {
    final isSelected = member['id'] == _activeMemberId;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF16833D).withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isSelected ? const Color(0xFF16833D) : Colors.grey.shade300, width: isSelected ? 2 : 1),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: const Color(0xFF16833D).withOpacity(0.12),
                    child: Icon(member['icon'] as IconData, color: const Color(0xFF16833D), size: 20),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(member['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text('${member['relation']} • Age ${member['age']} (${member['blood']})', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                    ],
                  ),
                ],
              ),
              if (isSelected)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: const Color(0xFF16833D), borderRadius: BorderRadius.circular(8)),
                  child: const Text('ACTIVE PROFILE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Guardian Permissions: ${member['permissions']}', style: TextStyle(color: Colors.grey.shade700, fontSize: 11)),
          const SizedBox(height: 12),
          if (!isSelected)
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF16833D), side: const BorderSide(color: Color(0xFF16833D))),
                onPressed: () => _switchProfile(member['id'] as String, member['name'] as String),
                child: const Text('Switch Active Profile to View Health Records'),
              ),
            ),
        ],
      ),
    );
  }
}
