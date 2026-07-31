import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'view/screens/login/pharmacy_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  runApp(const AdihatPharmacyApp());
}

class AdihatPharmacyApp extends StatelessWidget {
  const AdihatPharmacyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ADIHAT PMS Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF0FDF4),
        primaryColor: const Color(0xff0F766E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0F766E),
          primary: const Color(0xff0F766E),
          secondary: const Color(0xff059669),
        ),
      ),
      home: const PharmacyLoginScreen(),
    );
  }
}
