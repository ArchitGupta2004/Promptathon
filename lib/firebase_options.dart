import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyB3vJUq0V7ypqh4-Z46UVH1k_0gX9aPGb0",
    authDomain: "promptathon-999db.firebaseapp.com",
    projectId: "promptathon-999db",
    storageBucket: "promptathon-999db.firebasestorage.app",
    messagingSenderId: "354710752750",
    appId: "1:354710752750:web:479dda909060e008c892ff",
    measurementId: "G-34MZ9Y0YRP",
  );
}
