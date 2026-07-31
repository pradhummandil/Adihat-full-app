enum EnvironmentMode { development, staging, production }

class EnvConfig {
  static EnvironmentMode currentMode = EnvironmentMode.production;

  static String get apiBaseUrl {
    switch (currentMode) {
      case EnvironmentMode.development:
        return 'https://dev-api.adihat.health';
      case EnvironmentMode.staging:
        return 'https://staging-api.adihat.health';
      case EnvironmentMode.production:
        return 'https://api.adihat.health';
    }
  }

  static String get geminiApiKey => 'AIzaSyDemoEnterpriseGeminiApiKey';
  static bool get enableAnalytics => true;
  static bool get enableCrashlytics => true;
}
