import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'enterprise_auth_manager.dart';

/// GetX Route Guard Middleware for unauthorized route protection
class EnterpriseAuthMiddleware extends GetMiddleware {
  final String loginRoute;

  EnterpriseAuthMiddleware({this.loginRoute = '/login', int? priority})
      : super(priority: priority ?? 1);

  @override
  RouteSettings? redirect(String? route) {
    final authManager = EnterpriseAuthManager();
    final user = authManager.currentUserNotifier.value;

    if (user == null) {
      debugPrint('⛔ [AUTH_MIDDLEWARE] Blocked unauthenticated access to $route');
      authManager.logAuthEvent(
        action: 'UNAUTHORIZED_ROUTE_ATTEMPT',
        userId: 'anonymous',
        status: 'BLOCKED',
        details: {'targetRoute': route},
      );
      return RouteSettings(name: loginRoute);
    }
    return null;
  }
}

/// GetX Route Guard Middleware for role verification
class RoleGuardMiddleware extends GetMiddleware {
  final List<String> allowedRoles;
  final String fallbackRoute;

  RoleGuardMiddleware({
    required this.allowedRoles,
    this.fallbackRoute = '/login',
    int? priority,
  }) : super(priority: priority ?? 2);

  @override
  RouteSettings? redirect(String? route) {
    final authManager = EnterpriseAuthManager();
    final user = authManager.currentUserNotifier.value;

    if (user == null) {
      return RouteSettings(name: fallbackRoute);
    }

    // Async role verification trigger
    authManager.verifyRoleAccess(allowedRoles).then((isAllowed) {
      if (!isAllowed) {
        debugPrint('⛔ [ROLE_MIDDLEWARE] Role check failed for route: $route');
        Get.offAllNamed(fallbackRoute);
      }
    });

    return null;
  }
}
