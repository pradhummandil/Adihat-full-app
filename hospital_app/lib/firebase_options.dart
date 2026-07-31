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
    apiKey: 'AIzaSyDemoWebApiKeyForAdihatHIS',
    appId: '1:100000000000:web:adihat_his_web_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-his',
    authDomain: 'adihat-his.firebaseapp.com',
    storageBucket: 'adihat-his.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDemoAndroidApiKeyForAdihatHIS',
    appId: '1:100000000000:android:adihat_his_android_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-his',
    storageBucket: 'adihat-his.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDemoIosApiKeyForAdihatHIS',
    appId: '1:100000000000:ios:adihat_his_ios_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-his',
    storageBucket: 'adihat-his.appspot.com',
    iosBundleId: 'com.adihat.his.hospitalApp',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDemoMacosApiKeyForAdihatHIS',
    appId: '1:100000000000:ios:adihat_his_macos_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-his',
    storageBucket: 'adihat-his.appspot.com',
    iosBundleId: 'com.adihat.his.hospitalApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDemoWindowsApiKeyForAdihatHIS',
    appId: '1:100000000000:web:adihat_his_windows_app_id',
    messagingSenderId: '100000000000',
    projectId: 'adihat-his',
    authDomain: 'adihat-his.firebaseapp.com',
    storageBucket: 'adihat-his.appspot.com',
  );
}
