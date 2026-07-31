class SharedVersionManager {
  static const String currentVersion = '1.0.0';
  static const int buildNumber = 100;

  static bool isUpdateRequired(String minSupportedVersion) {
    return false; // Force update check logic
  }

  static bool isMaintenanceMode = false;
}
