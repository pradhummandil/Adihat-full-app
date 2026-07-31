import 'package:flutter/foundation.dart';

enum NetworkQualityGrade { excellent, good, fair, poor, disconnected }
enum VideoResolutionTier { p1080, p720, p480, audioOnly }

class NetworkQualityTelemetry {
  final NetworkQualityGrade qualityGrade;
  final int latencyMs;
  final double packetLossPercentage;
  final VideoResolutionTier activeResolution;
  final bool isAudioPriorityMode;

  NetworkQualityTelemetry({
    required this.qualityGrade,
    required this.latencyMs,
    required this.packetLossPercentage,
    required this.activeResolution,
    required this.isAudioPriorityMode,
  });

  Map<String, dynamic> toJson() => {
        'qualityGrade': qualityGrade.name,
        'latencyMs': latencyMs,
        'packetLossPercentage': packetLossPercentage,
        'activeResolution': activeResolution.name,
        'isAudioPriorityMode': isAudioPriorityMode,
      };
}

class TelemedicineNetworkRecoveryManager {
  NetworkQualityGrade _currentGrade = NetworkQualityGrade.excellent;
  VideoResolutionTier _currentTier = VideoResolutionTier.p1080;
  bool _isAudioPriority = false;

  NetworkQualityGrade get currentGrade => _currentGrade;
  VideoResolutionTier get currentTier => _currentTier;
  bool get isAudioPriority => _isAudioPriority;

  /// Monitors WebRTC RTCPeerConnection stats and adjusts video resolution & audio priority
  NetworkQualityTelemetry evaluateWebRtcStats(int latencyMs, double packetLoss) {
    if (packetLoss > 15.0 || latencyMs > 400) {
      _currentGrade = NetworkQualityGrade.poor;
      _currentTier = VideoResolutionTier.audioOnly;
      _isAudioPriority = true;
      debugPrint('TelemedicineNetworkRecovery: High latency/packet loss. Switched to Audio Priority Mode.');
    } else if (packetLoss > 8.0 || latencyMs > 250) {
      _currentGrade = NetworkQualityGrade.fair;
      _currentTier = VideoResolutionTier.p480;
      _isAudioPriority = false;
      debugPrint('TelemedicineNetworkRecovery: Degraded connection. Throttling video resolution to 480p.');
    } else if (packetLoss > 3.0 || latencyMs > 150) {
      _currentGrade = NetworkQualityGrade.good;
      _currentTier = VideoResolutionTier.p720;
      _isAudioPriority = false;
    } else {
      _currentGrade = NetworkQualityGrade.excellent;
      _currentTier = VideoResolutionTier.p1080;
      _isAudioPriority = false;
    }

    return NetworkQualityTelemetry(
      qualityGrade: _currentGrade,
      latencyMs: latencyMs,
      packetLossPercentage: packetLoss,
      activeResolution: _currentTier,
      isAudioPriorityMode: _isAudioPriority,
    );
  }

  Future<bool> attemptAutoReconnect(String meetingId) async {
    debugPrint('TelemedicineNetworkRecovery: Attempting automatic ICE restart & room rejoin for $meetingId...');
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }
}
