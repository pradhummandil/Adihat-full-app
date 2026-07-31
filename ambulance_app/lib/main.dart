import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'view/screens/login/ambulance_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  runApp(const AdihatAmbulanceApp());
}

class AdihatAmbulanceApp extends StatelessWidget {
  const AdihatAmbulanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ADIHAT EMS Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffFEF2F2),
        primaryColor: const Color(0xffDC2626),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xffDC2626),
          primary: const Color(0xffDC2626),
          secondary: const Color(0xff991B1B),
        ),
      ),
      home: const AmbulanceLoginScreen(),
    );
  }
}
