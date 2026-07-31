import 'package:flutter_test/flutter_test.dart';
import '../lib/constants/roles.dart';
import '../lib/security/security_manager.dart';
import '../lib/security/enterprise_auth_manager.dart';
import '../lib/security/auth_middleware.dart';

void main() {
  group('Enterprise Authentication & Custom Claims Hardening Tests', () {
    test('EnterpriseRoles normalization standardizes raw role strings', () {
      expect(EnterpriseRoles.normalizeRole('Super Admin'), EnterpriseRoles.superAdmin);
      expect(EnterpriseRoles.normalizeRole('doctor'), EnterpriseRoles.doctor);
      expect(EnterpriseRoles.normalizeRole('Physician'), EnterpriseRoles.doctor);
      expect(EnterpriseRoles.normalizeRole('HIS Admin'), EnterpriseRoles.hospitalAdmin);
      expect(EnterpriseRoles.normalizeRole('LIS Staff'), EnterpriseRoles.labAdmin);
      expect(EnterpriseRoles.normalizeRole('PMS Pharmacist'), EnterpriseRoles.pharmacist);
      expect(EnterpriseRoles.normalizeRole('EMS Dispatcher'), EnterpriseRoles.dispatcher);
      expect(EnterpriseRoles.normalizeRole('patient'), EnterpriseRoles.patient);
      expect(EnterpriseRoles.normalizeRole(null), EnterpriseRoles.patient);
    });

    test('EnterpriseRoles lists all 8 required enterprise roles', () {
      expect(EnterpriseRoles.allRoles.length >= 8, true);
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.patient));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.doctor));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.hospitalAdmin));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.hospitalStaff));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.labAdmin));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.pharmacist));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.dispatcher));
      expect(EnterpriseRoles.allRoles, contains(EnterpriseRoles.superAdmin));
    });

    test('SharedSecurityManager permissions evaluation works correctly', () {
      expect(SharedSecurityManager.hasRolePermission('super_admin', 'doctor'), true);
      expect(SharedSecurityManager.hasRolePermission('doctor', 'doctor'), true);
      expect(SharedSecurityManager.hasRolePermission('patient', 'doctor'), false);
    });

    test('EnterpriseAuthMiddleware initializes with default login route', () {
      final middleware = EnterpriseAuthMiddleware();
      expect(middleware.loginRoute, '/login');
      expect(middleware.priority, 1);
    });

    test('RoleGuardMiddleware initializes with allowed roles list', () {
      final roleGuard = RoleGuardMiddleware(
        allowedRoles: [EnterpriseRoles.doctor, EnterpriseRoles.superAdmin],
      );
      expect(roleGuard.allowedRoles, contains(EnterpriseRoles.doctor));
      expect(roleGuard.fallbackRoute, '/login');
      expect(roleGuard.priority, 2);
    });
  });
}
