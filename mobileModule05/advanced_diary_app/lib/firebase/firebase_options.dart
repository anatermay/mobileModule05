
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'Plataforma no configurada para Firebase.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCLGctLWDXUXvQhQggJASnwwWF0kDsk6kk',
    appId: '1:491189360807:android:a1394f558b0e714f812382',
    messagingSenderId: '491189360807',
    projectId: 'diary-app-6d907',
    storageBucket: 'diary-app-6d907.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBrGxP5YZElFuqlxiY9C9CWWQPdhCk_778',
    appId: '1:491189360807:web:e14f9f87c8d7cf06812382',
    messagingSenderId: '491189360807',
    projectId: 'diary-app-6d907',
    authDomain: 'diary-app-6d907.firebaseapp.com',
    storageBucket: 'diary-app-6d907.firebasestorage.app',
    measurementId: 'G-B7BYK04PGS',
  );
}
