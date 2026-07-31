import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../view/widgets/common/loading_screen.dart';
import 'package:get/get.dart';
import 'package:flutter/foundation.dart';

/// Prevent duplicate auth requests caused by fast/double button taps.
final _googleSignInMutex = _AsyncMutex();

Future<UserCredential?> signInWithGoogle() async {
  // Preserve existing public API.
  // Show loading screen (safely) and enforce minimum 3s display.
  return _googleSignInMutex.run<UserCredential?>(() async {
    final isDialogOpen = Get.isDialogOpen == true;

    if (!isDialogOpen) {
      Get.dialog(
        const loading_screen(),
        barrierDismissible: false,
      );
    }

    final startedAt = DateTime.now();
    try {
      final googleSignIn = GoogleSignIn();

      // Ensure we wait for sign-in AND minimum 3 seconds delay.
      final results = await Future.wait<dynamic>([
        googleSignIn.signIn().then((googleUser) async {
          if (googleUser == null) return null;

          final googleAuth = await googleUser.authentication;
          if (googleAuth.accessToken == null || googleAuth.idToken == null) {
            throw FirebaseAuthException(
              code: 'google_sign_in_failed',
              message: 'Missing Google auth tokens.',
            );
          }

          final credential = GoogleAuthProvider.credential(
            accessToken: googleAuth.accessToken,
            idToken: googleAuth.idToken,
          );

          return FirebaseAuth.instance.signInWithCredential(credential);
        }),
        Future.delayed(const Duration(seconds: 3)),
      ]);

      // Ensure dialog is closed even if sign-in finishes early.
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      // Keep original behavior: return Google user credential or null.
      return results[0] as UserCredential?;
    } catch (e, st) {
      debugPrint('Error signing in with Google: $e');
      debugPrint('Google sign-in stacktrace: $st');

      // Close loading dialog if still open.
      if (Get.isDialogOpen == true) {
        Get.back();
      }

      // Preserve flow by returning null on any failure.
      return null;
    } finally {
      // Preserve minimum loading time even when dialog lifecycle changes.
      final elapsed = DateTime.now().difference(startedAt);
      if (elapsed < const Duration(seconds: 3) && Get.isDialogOpen == true) {
        // Give the UI thread a moment; don't hold forever.
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }
  });
}

class PhoneAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Prevent duplicate verify/register requests for OTP.
  final _verifyMutex = _AsyncMutex();
  final _otpSignInMutex = _AsyncMutex();

  /// Mirrors existing API signature.
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required Function(String verificationId) codeSent,
    required Function(String error) onError,
  }) async {
    await _verifyMutex.run<void>(() async {
      // FlutterFire handles connectivity errors internally, but we still
      // surface consistent error messages to the caller.
      try {
        await _auth.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          timeout: const Duration(seconds: 60),
          verificationCompleted: (PhoneAuthCredential credential) async {
            // Preserve existing behavior: sign-in automatically.
            await _auth.signInWithCredential(credential);
          },
          verificationFailed: (FirebaseAuthException e) {
            final msg = (e.message ?? '').trim();
            onError(msg.isNotEmpty ? msg : 'Verification failed');
          },
          codeSent: (String verificationId, int? resendToken) {
            codeSent(verificationId);
          },
          codeAutoRetrievalTimeout: (String verificationId) {
            // Preserve API: original code ignored this callback.
            // Avoid changing flow; do not call onError automatically.
          },
        );
      } on FirebaseAuthException catch (e) {
        final msg = (e.message ?? '').trim();
        onError(msg.isNotEmpty ? msg : e.code);
      } on TimeoutException catch (_) {
        onError('Request timed out. Please try again.');
      } catch (e) {
        onError('Verification failed. Please check your connection.');
      }
    });
  }

  /// Mirrors existing API signature.
  Future<User?> signInWithOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    return _otpSignInMutex.run<User?>(() async {
      try {
        final credential = PhoneAuthProvider.credential(
          verificationId: verificationId,
          smsCode: smsCode,
        );

        final result = await _auth.signInWithCredential(credential);
        return result.user;
      } on FirebaseAuthException catch (e) {
        debugPrint('OTP sign-in failed: ${e.code} ${e.message}');
        return null;
      } on TimeoutException catch (_) {
        debugPrint('OTP sign-in timed out');
        return null;
      } catch (e) {
        debugPrint('OTP sign-in failed: $e');
        return null;
      }
    });
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  User? get currentUser => _auth.currentUser;
}

/// Minimal async mutex to prevent duplicate auth requests.
class _AsyncMutex {
  Completer<void>? _pending;

  Future<T> run<T>(Future<T> Function() action) async {
    // If another action is running, wait for it.
    final existing = _pending;
    if (existing != null) {
      await existing.future;
    }

    _pending = Completer<void>();
    try {
      return await action();
    } finally {
      final completer = _pending;
      _pending = null;
      completer?.complete();
    }
  }
}
