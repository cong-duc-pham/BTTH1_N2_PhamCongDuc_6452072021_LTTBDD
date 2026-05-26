import 'package:firebase_core/firebase_core.dart';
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
          'Hay cau hinh FirebaseOptions cho Linux neu ban chay tren Linux.',
        );
      default:
        throw UnsupportedError('Nen tang nay chua duoc cau hinh Firebase.');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_WEB_API_KEY',
    appId: 'YOUR_WEB_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'th2-lttbdd',
    authDomain: 'th2-lttbdd.firebaseapp.com',
    storageBucket: 'th2-lttbdd.appspot.com',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCwjUcctHk0BwFN-OLUewd7nWKqmFjwHIc',
    appId: '1:638632887675:android:174888e906aa3c590ca9de',
    messagingSenderId: '638632887675',
    projectId: 'th2-lttbdd',
    storageBucket: 'th2-lttbdd.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY',
    appId: 'YOUR_IOS_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'th2-lttbdd',
    storageBucket: 'th2-lttbdd.appspot.com',
    iosBundleId: 'com.example.uiLogin',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'YOUR_MACOS_API_KEY',
    appId: 'YOUR_MACOS_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'th2-lttbdd',
    storageBucket: 'th2-lttbdd.appspot.com',
    iosBundleId: 'com.example.uiLogin',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'YOUR_WINDOWS_API_KEY',
    appId: 'YOUR_WINDOWS_APP_ID',
    messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
    projectId: 'th2-lttbdd',
    authDomain: 'th2-lttbdd.firebaseapp.com',
    storageBucket: 'th2-lttbdd.appspot.com',
  );
}
