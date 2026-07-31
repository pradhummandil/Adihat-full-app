import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedMemoryCache {
  static final Map<String, dynamic> _cache = {};

  static void set(String key, dynamic val) {
    _cache[key] = val;
  }

  static dynamic get(String key) {
    return _cache[key];
  }

  static void clear() {
    _cache.clear();
  }
}

class SharedStorageCache {
  static Future<bool> saveString(String key, String val) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.setString(key, val);
  }

  static Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }
}

class BackgroundSyncManager {
  static void syncPendingWrites() {
    debugPrint('BackgroundSyncManager: Checking for pending offline writes...');
  }
}
