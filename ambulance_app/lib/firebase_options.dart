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
    apiKey: 'AIzaSyDemoWebApiKeyForAdihatEMS',
    appId: '1:100000000000:web:adihat_ems_web_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-ems',
    authDomain: 'adihat-ems.firebaseapp.com',
    storageBucket: 'adihat-ems.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDemoAndroidApiKeyForAdihatEMS',
    appId: '1:100000000000:android:adihat_ems_android_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-ems',
    storageBucket: 'adihat-ems.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDemoIosApiKeyForAdihatEMS',
    appId: '1:100000000000:ios:adihat_ems_ios_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-ems',
    storageBucket: 'adihat-ems.appspot.com',
    iosBundleId: 'com.adihat.ems.ambulanceApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDemoMacosApiKeyForAdihatEMS',
    appId: '1:100000000000:ios:adihat_ems_macos_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-ems',
    storageBucket: 'adihat-ems.appspot.com',
    iosBundleId: 'com.adihat.ems.ambulanceApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDemoWindowsApiKeyForAdihatEMS',
    appId: '1:100000000000:web:adihat_ems_windows_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-ems',
    authDomain: 'adihat-ems.firebaseapp.com',
    storageBucket: 'adihat-ems.appspot.com',
  );
}
