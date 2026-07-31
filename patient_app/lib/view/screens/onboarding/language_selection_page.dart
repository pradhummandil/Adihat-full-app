import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:adihat/view/screens/onboarding/start_screen1.dart';

class LanguageSelectionPage extends StatefulWidget {
  @override
  _LanguageSelectionPageState createState() => _LanguageSelectionPageState();
}

class _LanguageSelectionPageState extends State<LanguageSelectionPage> {
  String? selectedLanguage;

  Future<void> _saveLanguage() async {
    if (selectedLanguage != null) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("preferred_language", selectedLanguage!);

      // ✅ After saving → go to onboarding/login screen
      Get.offAll(() => StartScreen1(),
          transition: Transition.rightToLeft,
          duration: Duration(milliseconds: 300));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Choose Your Language",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),

          SizedBox(height: 20),
          DropdownButton<String>(
            value: selectedLanguage,
            hint: Text("Select Language"),
            items: ["English", "Hindi", "Tamil", "Bengali"].map((lang) {
              return DropdownMenuItem(
                value: lang,
                child: Text(lang),
              );
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedLanguage = value;
              });
            },
          ),

          SizedBox(height: 40),
          ElevatedButton(
            onPressed: _saveLanguage,
            child: Text("Continue"),
          ),
        ],
      ),
    );
  }
}
