import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyD5-aMd6gfgEYCZtrA-FRvi6GHU508k6h4",
            authDomain: "agrovet-app-6f1cc.firebaseapp.com",
            projectId: "agrovet-app-6f1cc",
            storageBucket: "agrovet-app-6f1cc.firebasestorage.app",
            messagingSenderId: "227999926749",
            appId: "1:227999926749:web:d5150f0daedaed7351ce34"));
  } else {
    await Firebase.initializeApp();
  }
}
