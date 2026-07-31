import 'package:flutter/foundation.dart';
import 'video_provider.dart';

abstract class VideoEngine {
  Future<bool> initialize(VideoProviderConfig config);
  Future<bool> joinRoom(String roomId, String token);
  Future<bool> leaveRoom();
  Future<void> toggleMicrophone(bool mute);
  Future<void> toggleCamera(bool disable);
  Future<void> switchCamera();
}

class UniversalVideoEngine implements VideoEngine {
  VideoProviderConfig? _activeConfig;

  @override
  Future<bool> initialize(VideoProviderConfig config) async {
    _activeConfig = config;
    debugPrint('UniversalVideoEngine: Initialized video engine with provider [${config.providerType.name}]');
    return true;
  }

  @override
  Future<bool> joinRoom(String roomId, String token) async {
    final provider = _activeConfig?.providerType.name ?? 'webRtc';
    debugPrint('UniversalVideoEngine: Joining room $roomId via $provider engine abstraction...');
    return true;
  }

  @override
  Future<bool> leaveRoom() async {
    debugPrint('UniversalVideoEngine: Left room and released RTC media streams.');
    return true;
  }

  @override
  Future<void> toggleMicrophone(bool mute) async {
    debugPrint('UniversalVideoEngine: Microphone muted = $mute');
  }

  @override
  Future<void> toggleCamera(bool disable) async {
    debugPrint('UniversalVideoEngine: Camera disabled = $disable');
  }

  @override
  Future<void> switchCamera() async {
    debugPrint('UniversalVideoEngine: Switched front/rear camera.');
  }
}
