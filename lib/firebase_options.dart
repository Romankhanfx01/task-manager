import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDSp74OcTRZvv4DecUMS1ClnOKjkhfhfLw',
    appId: '1:507977127168:android:74da600d67afc21295cfe5',
    messagingSenderId: '507977127168',
    projectId: 'task-manager-4a9de',
    storageBucket: 'task-manager-4a9de.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDXQ5cPe0-ClphhhWewWgoCDVbz9zbvhls',
    appId: '1:507977127168:ios:4894a5db90aaec3795cfe5',
    messagingSenderId: '507977127168',
    projectId: 'task-manager-4a9de',
    storageBucket: 'task-manager-4a9de.firebasestorage.app',
    iosBundleId: 'com.example.taskFlow',
  );

}