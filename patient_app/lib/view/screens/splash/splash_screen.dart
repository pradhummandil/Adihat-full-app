import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:adihat/view/screens/onboarding/language_selection_page.dart';
import 'package:adihat/view/screens/home/home_page.dart';
import 'package:adihat/services/user_session.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  SplashScreenState createState() => SplashScreenState();
}

class SplashScreenState extends State<SplashScreen> {
  bool _startupRan = false;
  bool _navigationDone = false;

  @override
  void initState() {
    super.initState();
    _checkUserSession();
  }

  Future<void> _checkUserSession() async {
    // Ensure startup cannot execute twice.
    if (_startupRan) return;
    _startupRan = true;

    // Prevent navigation from firing multiple times.
    if (_navigationDone) return;

    try {
      const startupTimeout = Duration(seconds: 10);

      final bool isLoggedIn = await _withTimeout(
        UserSession.isUserLoggedIn(),
        startupTimeout,
        fallback: false,
      );

      if (!mounted || _navigationDone) return;
      _navigationDone = true;

      if (isLoggedIn) {
        // ✅ Already logged in → go to HomePage
        Get.offAll(() => HomePage(),
            transition: Transition.zoom, duration: Duration(milliseconds: 300));
      } else {
        // ❌ Not logged in → Always show Language Selection first
        Get.offAll(() => LanguageSelectionPage(),
            transition: Transition.fadeIn,
            duration: Duration(milliseconds: 300));
      }
    } catch (e, st) {
      debugPrint('Splash startup failed: $e');
      debugPrint('Splash startup stack: $st');

      // Fail-safe: preserve existing routing behavior (not logged in).
      if (!mounted || _navigationDone) return;
      _navigationDone = true;
      Get.offAll(() => LanguageSelectionPage(),
          transition: Transition.fadeIn, duration: Duration(milliseconds: 300));
    }
  }

  Future<T> _withTimeout<T>(
    Future<T> future,
    Duration timeout, {
    required T fallback,
  }) async {
    try {
      return await future.timeout(timeout);
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SplashScreenWidget();
  }
}

class SplashScreenWidget extends StatelessWidget {
  const SplashScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    double size = MediaQuery.of(context).size.width * 0.95;
    return Scaffold(
      backgroundColor: Color(0xFFC2E96A),
      body: Center(
        child: Image.asset('assets/images/adihatlogo.png', width: size / 4),
      ),
    );
  }
}
