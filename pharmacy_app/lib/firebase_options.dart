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
    apiKey: 'AIzaSyDemoWebApiKeyForAdihatPMS',
    appId: '1:100000000000:web:adihat_pms_web_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-pms',
    authDomain: 'adihat-pms.firebaseapp.com',
    storageBucket: 'adihat-pms.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDemoAndroidApiKeyForAdihatPMS',
    appId: '1:100000000000:android:adihat_pms_android_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-pms',
    storageBucket: 'adihat-pms.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDemoIosApiKeyForAdihatPMS',
    appId: '1:100000000000:ios:adihat_pms_ios_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-pms',
    storageBucket: 'adihat-pms.appspot.com',
    iosBundleId: 'com.adihat.pms.pharmacyApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDemoMacosApiKeyForAdihatPMS',
    appId: '1:100000000000:ios:adihat_pms_macos_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-pms',
    storageBucket: 'adihat-pms.appspot.com',
    iosBundleId: 'com.adihat.pms.pharmacyApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDemoWindowsApiKeyForAdihatPMS',
    appId: '1:100000000000:web:adihat_pms_windows_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-pms',
    authDomain: 'adihat-pms.firebaseapp.com',
    storageBucket: 'adihat-pms.appspot.com',
  );
}
