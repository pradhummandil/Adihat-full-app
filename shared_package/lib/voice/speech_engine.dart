import 'dart:async';
import 'package:flutter/foundation.dart';

/// Speech-to-Text Transcription Result Model
class SpeechToTextResult {
  final String text;
  final double confidence; // 0.0 to 1.0
  final bool isFinal;
  final String languageCode;
  final bool isOffline;

  SpeechToTextResult({
    required this.text,
    this.confidence = 0.95,
    this.isFinal = true,
    this.languageCode = 'en-US',
    this.isOffline = false,
  });

  Map<String, dynamic> toJson() => {
        'text': text,
        'confidence': confidence,
        'isFinal': isFinal,
        'languageCode': languageCode,
        'isOffline': isOffline,
      };
}

/// Text-to-Speech Configuration Model
class TextToSpeechConfig {
  final String languageCode;
  final double pitch; // 0.5 to 1.5
  final double rate; // 0.5 to 1.5
  final double volume; // 0.0 to 1.0

  const TextToSpeechConfig({
    this.languageCode = 'en-US',
    this.pitch = 1.0,
    this.rate = 1.0,
    this.volume = 1.0,
  });
}

/// Enterprise Speech Engine handling STT, TTS, and Offline Fallback
class EnterpriseSpeechEngine {
  static bool _isListening = false;
  static bool _isSpeaking = false;
  static bool _isOfflineMode = false;
  static StreamController<SpeechToTextResult>? _speechStreamController;

  static bool get isListening => _isListening;
  static bool get isSpeaking => _isSpeaking;
  static bool get isOfflineMode => _isOfflineMode;

  /// Set offline fallback status
  static void setOfflineMode(bool offline) {
    _isOfflineMode = offline;
    debugPrint('EnterpriseSpeechEngine: Offline mode set to $offline');
  }

  /// Start Listening to Speech Input (STT)
  static Stream<SpeechToTextResult> listenToSpeech({
    String languageCode = 'en-US',
    String? simulatedInput,
  }) {
    _isListening = true;
    _speechStreamController = StreamController<SpeechToTextResult>.broadcast();

    debugPrint('EnterpriseSpeechEngine: Listening for speech input in $languageCode (Offline: $_isOfflineMode)...');

    // Simulate real-time speech streaming
    final spokenText = simulatedInput ?? _getSampleSpeechForLanguage(languageCode);

    Timer(const Duration(milliseconds: 600), () {
      if (_isListening && _speechStreamController != null && !_speechStreamController!.isClosed) {
        _speechStreamController!.add(
          SpeechToTextResult(
            text: spokenText,
            confidence: _isOfflineMode ? 0.88 : 0.98,
            isFinal: true,
            languageCode: languageCode,
            isOffline: _isOfflineMode,
          ),
        );
      }
    });

    return _speechStreamController!.stream;
  }

  /// Stop Speech Recognition
  static Future<void> stopListening() async {
    _isListening = false;
    await _speechStreamController?.close();
    _speechStreamController = null;
    debugPrint('EnterpriseSpeechEngine: Stopped listening.');
  }

  /// Synthesize & Speak Text (TTS)
  static Future<bool> speakText(
    String text, {
    TextToSpeechConfig config = const TextToSpeechConfig(),
  }) async {
    if (text.trim().isEmpty) return false;
    _isSpeaking = true;
    debugPrint('EnterpriseSpeechEngine TTS (${config.languageCode}): Speaking -> "$text"');

    // Simulate TTS playback duration
    final durationMs = (text.length * 50).clamp(1000, 5000);
    await Future.delayed(Duration(milliseconds: durationMs));

    _isSpeaking = false;
    return true;
  }

  /// Stop TTS Playback
  static Future<void> stopSpeaking() async {
    _isSpeaking = false;
    debugPrint('EnterpriseSpeechEngine: TTS playback stopped.');
  }

  static String _getSampleSpeechForLanguage(String lang) {
    switch (lang) {
      case 'es-ES':
        return '¿Cuáles son mis resultados de laboratorio de hoy?';
      case 'hi-IN':
        return 'मेरी आज की दवाओं की सूची और पानी का लक्ष्य दिखाएं।';
      case 'fr-FR':
        return 'Prendre rendez-vous avec le Dr John demain à 10h.';
      case 'de-DE':
        return 'Zeige meine Blutdruckwerte und Medikamentenerinnerungen.';
      case 'ar-SA':
        return 'هل تم حجز موعد الاستشارة مع الطبيب؟';
      case 'zh-CN':
        return '请显示我今天的健康计划和用药提醒。';
      default:
        return 'Check my blood sugar report and log 500 mL water.';
    }
  }
}
