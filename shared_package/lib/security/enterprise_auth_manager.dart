import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/roles.dart';
import 'security_manager.dart';

/// Centralized Enterprise Authentication Security Manager
class EnterpriseAuthManager {
  static final EnterpriseAuthManager _instance = EnterpriseAuthManager._internal();
  factory EnterpriseAuthManager() => _instance;
  EnterpriseAuthManager._internal();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  ValueNotifier<User?> currentUserNotifier = ValueNotifier<User?>(null);
  VoidCallback? onSessionExpiredCallback;

  /// Initialize auth listeners and silent login restoration
  Future<User?> initialize() async {
    final user = _auth.currentUser;
    currentUserNotifier.value = user;

    _auth.authStateChanges().listen((User? updatedUser) {
      currentUserNotifier.value = updatedUser;
      if (updatedUser == null && user != null) {
        handleSessionExpiration();
      }
    });

    if (user != null) {
      final isValid = await validateSession();
      if (isValid) {
        await refreshToken();
        return user;
      } else {
        await secureLogout();
        return null;
      }
    }
    return null;
  }

  /// 1. Custom Claims Role Extractor with Firestore fallback
  Future<String> getUserRole({bool forceRefresh = false, String? fallbackRole}) async {
    final user = _auth.currentUser;
    if (user == null) return fallbackRole ?? EnterpriseRoles.patient;

    try {
      final idTokenResult = await user.getIdTokenResult(forceRefresh);
      final claims = idTokenResult.claims;

      if (claims != null && claims.containsKey('role') && claims['role'] != null) {
        return EnterpriseRoles.normalizeRole(claims['role'].toString());
      }
    } catch (e) {
      debugPrint('⚠️ [ENTERPRISE_AUTH] Error reading token claims: $e');
    }

    // Firestore profile fallback if custom claims are not present on token
    try {
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      if (userDoc.exists && userDoc.data() != null) {
        final data = userDoc.data()!;
        final roleStr = data['role'] ?? data['userType'] ?? data['type'];
        if (roleStr != null) {
          return EnterpriseRoles.normalizeRole(roleStr.toString());
        }
      }
    } catch (e) {
      debugPrint('⚠️ [ENTERPRISE_AUTH] Error fetching user role from Firestore: $e');
    }

    return EnterpriseRoles.normalizeRole(fallbackRole);
  }

  /// 2. Automatic Session Validation
  Future<bool> validateSession() async {
    final user = _auth.currentUser;
    if (user == null) return false;

    try {
      final tokenResult = await user.getIdTokenResult();
      final authTime = tokenResult.authTime;
      final expirationTime = tokenResult.expirationTime;
      final now = DateTime.now();

      if (expirationTime != null && now.isAfter(expirationTime)) {
        debugPrint('⛔ [ENTERPRISE_AUTH] Session token expired.');
        return false;
      }

      // Check max session duration (e.g. 24 hours of total session age before forcing refresh)
      if (authTime != null && now.difference(authTime).inHours > 24) {
        final refreshedToken = await refreshToken();
        return refreshedToken != null;
      }

      return true;
    } catch (e) {
      debugPrint('⛔ [ENTERPRISE_AUTH] Session validation failure: $e');
      return false;
    }
  }

  /// 3. Token Refresh Handling
  Future<String?> refreshToken() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      final newToken = await user.getIdToken(true);
      debugPrint('🔑 [ENTERPRISE_AUTH] Auth token refreshed successfully.');
      await logAuthEvent(
        action: 'TOKEN_REFRESH',
        userId: user.uid,
        status: 'SUCCESS',
      );
      return newToken;
    } catch (e) {
      debugPrint('⛔ [ENTERPRISE_AUTH] Token refresh failed: $e');
      await logAuthEvent(
        action: 'TOKEN_REFRESH',
        userId: user.uid,
        status: 'FAILED',
        details: {'error': e.toString()},
      );
      return null;
    }
  }

  /// 4. Multi-device Session Support
  Future<void> recordSessionStart({required String role, Map<String, dynamic>? metadata}) async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      String? deviceId = prefs.getString('adihat_device_id');
      if (deviceId == null || deviceId.isEmpty) {
        deviceId = 'device_${DateTime.now().millisecondsSinceEpoch}';
        await prefs.setString('adihat_device_id', deviceId);
      }

      final sessionRef = _firestore
          .collection('users')
          .doc(user.uid)
          .collection('auth_sessions')
          .doc(deviceId);

      final sessionData = {
        'sessionId': deviceId,
        'userId': user.uid,
        'email': user.email ?? '',
        'role': role,
        'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
        'lastActiveTimestamp': FieldValue.serverTimestamp(),
        'createdAt': FieldValue.serverTimestamp(),
        'isActive': true,
        if (metadata != null) ...metadata,
      };

      await sessionRef.set(sessionData, SetOptions(merge: true));
      debugPrint('📱 [ENTERPRISE_AUTH] Multi-device session recorded ($deviceId).');
    } catch (e) {
      debugPrint('⚠️ [ENTERPRISE_AUTH] Error recording multi-device session: $e');
    }
  }

  /// 5. Secure Logout
  Future<void> secureLogout() async {
    final user = _auth.currentUser;
    final uid = user?.uid ?? 'anonymous';

    try {
      await logAuthEvent(
        action: 'SECURE_LOGOUT',
        userId: uid,
        status: 'SUCCESS',
      );

      if (user != null) {
        final prefs = await SharedPreferences.getInstance();
        final deviceId = prefs.getString('adihat_device_id');
        if (deviceId != null) {
          await _firestore
              .collection('users')
              .doc(user.uid)
              .collection('auth_sessions')
              .doc(deviceId)
              .update({
            'isActive': false,
            'loggedOutAt': FieldValue.serverTimestamp(),
          }).catchError((_) {});
        }
      }

      // Clear local auth tokens
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('auth_token');
      await prefs.remove('user_role');

      // Firebase Sign Out
      await _auth.signOut();
      currentUserNotifier.value = null;

      SharedSecurityManager.auditSecurityEvent(uid, 'LOGOUT', 'AUTH_SYSTEM');
      debugPrint('🔒 [ENTERPRISE_AUTH] Secure logout completed.');
    } catch (e) {
      debugPrint('⚠️ [ENTERPRISE_AUTH] Error during secure logout: $e');
    }
  }

  /// 6. Session Expiration Handling
  void handleSessionExpiration() {
    debugPrint('⚠️ [ENTERPRISE_AUTH] Session expired. Redirecting to auth screen.');
    if (onSessionExpiredCallback != null) {
      onSessionExpiredCallback!();
    }
  }

  /// 7 & 8. Role Verification & Unauthorized Access Prevention
  Future<bool> verifyRoleAccess(List<String> allowedRoles) async {
    final user = _auth.currentUser;
    if (user == null) return false;

    final currentRole = await getUserRole();
    if (currentRole == EnterpriseRoles.superAdmin) return true;

    final isAllowed = allowedRoles.contains(currentRole);
    if (!isAllowed) {
      await logAuthEvent(
        action: 'UNAUTHORIZED_ACCESS_ATTEMPT',
        userId: user.uid,
        role: currentRole,
        status: 'DENIED',
        details: {'allowedRoles': allowedRoles},
      );
    }
    return isAllowed;
  }

  /// 9. Silent Login Restoration
  Future<User?> restoreSessionSilently() async {
    return await initialize();
  }

  /// 10. Authentication Audit Logging
  Future<void> logAuthEvent({
    required String action,
    required String userId,
    String? role,
    String? status,
    Map<String, dynamic>? details,
  }) async {
    try {
      SharedSecurityManager.auditSecurityEvent(userId, action, status ?? 'INFO');

      final logData = {
        'timestamp': FieldValue.serverTimestamp(),
        'action': action,
        'userId': userId,
        'role': role ?? 'unknown',
        'status': status ?? 'SUCCESS',
        'platform': kIsWeb ? 'web' : defaultTargetPlatform.name,
        if (details != null) 'details': details,
      };

      try {
        await _firestore.collection('audit_logs').add(logData);
      } catch (e) {
        debugPrint('⚠️ [ENTERPRISE_AUTH] Could not write audit_log to Firestore: $e');
      }
    } catch (e) {
      debugPrint('⚠️ [ENTERPRISE_AUTH] Audit log error: $e');
    }
  }
}
