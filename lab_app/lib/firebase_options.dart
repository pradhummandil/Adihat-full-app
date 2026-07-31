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
    apiKey: 'AIzaSyDemoWebApiKeyForAdihatLIS',
    appId: '1:100000000000:web:adihat_lis_web_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-lis',
    authDomain: 'adihat-lis.firebaseapp.com',
    storageBucket: 'adihat-lis.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDemoAndroidApiKeyForAdihatLIS',
    appId: '1:100000000000:android:adihat_lis_android_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-lis',
    storageBucket: 'adihat-lis.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDemoIosApiKeyForAdihatLIS',
    appId: '1:100000000000:ios:adihat_lis_ios_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-lis',
    storageBucket: 'adihat-lis.appspot.com',
    iosBundleId: 'com.adihat.lis.labApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDemoMacosApiKeyForAdihatLIS',
    appId: '1:100000000000:ios:adihat_lis_macos_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-lis',
    storageBucket: 'adihat-lis.appspot.com',
    iosBundleId: 'com.adihat.lis.labApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDemoWindowsApiKeyForAdihatLIS',
    appId: '1:100000000000:web:adihat_lis_windows_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-lis',
    authDomain: 'adihat-lis.firebaseapp.com',
    storageBucket: 'adihat-lis.appspot.com',
  );
}
