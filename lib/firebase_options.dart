// File generated manually to support Android + Web
// ignore_for_file: type=lint
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for iOS. Run FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macOS. Run FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for Windows. Run FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for Linux. Run FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBwFdGucp2781VW-_7ellkoaXqECvetSWI',
    appId: '1:298259605300:android:5c8a2ad9cb2bb156e92761',
    messagingSenderId: '298259605300',
    projectId: 'rebuyapp-34f58',
    storageBucket: 'rebuyapp-34f58.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCHs8eo7hezEZpQK6uOY6LIdiapatMV0-4',
    authDomain: 'rebuyapp-34f58.firebaseapp.com',
    projectId: 'rebuyapp-34f58',
    storageBucket: 'rebuyapp-34f58.firebasestorage.app',
    messagingSenderId: '298259605300',
    appId: '1:298259605300:web:17567e029cfec031e92761',
    measurementId: 'G-FZC4J2PKP2',
  );
}
