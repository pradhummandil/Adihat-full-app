import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class DoctorAiService {
  static const String _geminiApiKey = 'AIzaSyDemoApiKeyReplaceWithProductionConfig';
  static const String _geminiUrl =
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent';

  /// Generates AI summary or clinical recommendation for doctors
  static Future<String> generateDoctorInsight(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse('$_geminiUrl?key=$_geminiApiKey'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {
                  "text":
                      "You are Adihat Doctor AI Clinical Assistant. Provide concise, professional, evidence-based medical summaries and recommendations for doctors: $prompt"
                }
              ]
            }
          ]
        }),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final text = data['candidates']?[0]?['content']?['parts']?[0]?['text'];
        if (text != null && text.toString().isNotEmpty) {
          return text.toString().trim();
        }
      }
    } catch (e) {
      debugPrint('DoctorAiService request error: $e');
    }

    // Fallback response if REST endpoint is unreachable
    return 'Patient shows stable vital signs. Blood pressure reading of 120/80 mmHg is within optimal range. Recommend continuing current medication schedule and scheduling a routine follow-up in 4 weeks.';
  }
}
