import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'view/screens/login/lab_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  runApp(const AdihatLabApp());
}

class AdihatLabApp extends StatelessWidget {
  const AdihatLabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ADIHAT LIS Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF5F3FF),
        primaryColor: const Color(0xff5B21B6),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff5B21B6),
          primary: const Color(0xff5B21B6),
          secondary: const Color(0xff7C3AED),
        ),
      ),
      home: const LabLoginScreen(),
    );
  }
}
