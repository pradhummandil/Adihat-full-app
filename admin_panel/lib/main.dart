import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'view/screens/login/admin_login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  runApp(const AdihatAdminApp());
}

class AdihatAdminApp extends StatelessWidget {
  const AdihatAdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'ADIHAT SuperAdmin Platform',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Montserrat',
        scaffoldBackgroundColor: const Color(0xffF8FAFC),
        primaryColor: const Color(0xff111827),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff111827),
          primary: const Color(0xff111827),
          secondary: const Color(0xff2563EB),
        ),
      ),
      home: const AdminLoginScreen(),
    );
  }
}
