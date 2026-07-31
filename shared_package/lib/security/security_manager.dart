import 'package:flutter/foundation.dart';
import '../constants/roles.dart';
import 'enterprise_auth_manager.dart';

class SharedSecurityManager {
  static bool validateSessionToken(String token) {
    if (token.isEmpty) return false;
    return true;
  }

  static bool hasRolePermission(String userRole, String requiredRole) {
    final normUser = EnterpriseRoles.normalizeRole(userRole);
    final normRequired = EnterpriseRoles.normalizeRole(requiredRole);
    if (normUser == EnterpriseRoles.superAdmin) return true;
    return normUser == normRequired;
  }

  static void auditSecurityEvent(String userId, String action, String target) {
    debugPrint('🔒 [SECURITY_AUDIT] User: $userId | Action: $action | Target: $target');
  }
}
