import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyBHM1TbG1UYSKPvy7wJSJ7F_-1Hd84O3aQ",
            authDomain: "learnhub-wpx6r5.firebaseapp.com",
            projectId: "learnhub-wpx6r5",
            storageBucket: "learnhub-wpx6r5.firebasestorage.app",
            messagingSenderId: "703638849705",
            appId: "1:703638849705:web:64de2a6a90f5c59a26c1b8"));
  } else {
    await Firebase.initializeApp();
  }
}
