import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'view/screens/login/hospital_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  runApp(const AdihatHospitalApp());
}

class AdihatHospitalApp extends StatelessWidget {
  const AdihatHospitalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ADIHAT HIS Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF0F9FF),
        primaryColor: const Color(0xff0A2540),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0A2540),
          primary: const Color(0xff0A2540),
          secondary: const Color(0xff0EA5E9),
        ),
      ),
      home: const HospitalLoginScreen(),
    );
  }
}
