enum VideoProviderType { agora, hundredMs, liveKit, webRtc }

class VideoProviderConfig {
  final VideoProviderType providerType;
  final String appId;
  final String? token;
  final String? serverUrl;

  VideoProviderConfig({
    required this.providerType,
    required this.appId,
    this.token,
    this.serverUrl,
  });
}
