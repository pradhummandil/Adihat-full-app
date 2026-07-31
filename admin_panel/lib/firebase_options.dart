import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDemoWebApiKeyForAdihatAdmin',
    appId: '1:100000000000:web:adihat_admin_web_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-admin',
    authDomain: 'adihat-admin.firebaseapp.com',
    storageBucket: 'adihat-admin.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDemoAndroidApiKeyForAdihatAdmin',
    appId: '1:100000000000:android:adihat_admin_android_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-admin',
    storageBucket: 'adihat-admin.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDemoIosApiKeyForAdihatAdmin',
    appId: '1:100000000000:ios:adihat_admin_ios_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-admin',
    storageBucket: 'adihat-admin.appspot.com',
    iosBundleId: 'com.adihat.admin.adminPanel',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDemoMacosApiKeyForAdihatAdmin',
    appId: '1:100000000000:ios:adihat_admin_macos_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-admin',
    storageBucket: 'adihat-admin.appspot.com',
    iosBundleId: 'com.adihat.admin.adminPanel',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDemoWindowsApiKeyForAdihatAdmin',
    appId: '1:100000000000:web:adihat_admin_windows_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-admin',
    authDomain: 'adihat-admin.firebaseapp.com',
    storageBucket: 'adihat-admin.appspot.com',
  );
}
