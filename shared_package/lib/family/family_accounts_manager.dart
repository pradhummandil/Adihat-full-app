import 'package:flutter/foundation.dart';

enum FamilyRelationship { parent, child, spouse, dependent }

class FamilyMemberProfile {
  final String memberId; // PADHxxxxxx
  final String primaryPatientId; // Head of Family PADHxxxxxx
  final String fullName;
  final FamilyRelationship relationship;
  final int age;
  final String bloodGroup;
  final String guardianPermissionLevel; // FULL_ACCESS, READ_ONLY, APPOINTMENTS_ONLY
  final bool isSubAccount;

  FamilyMemberProfile({
    required this.memberId,
    required this.primaryPatientId,
    required this.fullName,
    required this.relationship,
    required this.age,
    required this.bloodGroup,
    required this.guardianPermissionLevel,
    required this.isSubAccount,
  });

  Map<String, dynamic> toJson() => {
        'memberId': memberId,
        'primaryPatientId': primaryPatientId,
        'fullName': fullName,
        'relationship': relationship.name,
        'age': age,
        'bloodGroup': bloodGroup,
        'guardianPermissionLevel': guardianPermissionLevel,
        'isSubAccount': isSubAccount,
      };
}

class FamilyAccountsManager {
  static String _activeProfileId = 'PADHE35100';

  static String get activeProfileId => _activeProfileId;

  static void switchActiveProfile(String memberId) {
    _activeProfileId = memberId;
    debugPrint('FamilyAccountsManager: Switched active profile to $memberId');
  }

  static Future<List<FamilyMemberProfile>> getFamilyMembers(String primaryPatientId) async {
    debugPrint('FamilyAccountsManager: Fetching family accounts for $primaryPatientId');

    return [
      FamilyMemberProfile(
        memberId: primaryPatientId,
        primaryPatientId: primaryPatientId,
        fullName: 'Prashant Pradhan (Self)',
        relationship: FamilyRelationship.spouse,
        age: 30,
        bloodGroup: 'O+',
        guardianPermissionLevel: 'FULL_ACCESS',
        isSubAccount: false,
      ),
      FamilyMemberProfile(
        memberId: 'PADH77102',
        primaryPatientId: primaryPatientId,
        fullName: 'Sunita Pradhan (Mother)',
        relationship: FamilyRelationship.parent,
        age: 58,
        bloodGroup: 'B+',
        guardianPermissionLevel: 'FULL_ACCESS',
        isSubAccount: true,
      ),
      FamilyMemberProfile(
        memberId: 'PADH88214',
        primaryPatientId: primaryPatientId,
        fullName: 'Aarav Pradhan (Son)',
        relationship: FamilyRelationship.child,
        age: 6,
        bloodGroup: 'O+',
        guardianPermissionLevel: 'FULL_ACCESS',
        isSubAccount: true,
      ),
    ];
  }
}
