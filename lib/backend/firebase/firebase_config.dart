import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDvsSq6f_ib_Ib1mUPeSPxTout4fCAtbAw",
            authDomain: "m-yworkshop-fj5qoz.firebaseapp.com",
            projectId: "m-yworkshop-fj5qoz",
            storageBucket: "m-yworkshop-fj5qoz.firebasestorage.app",
            messagingSenderId: "561817044791",
            appId: "1:561817044791:web:626e44a7d8c7dce74e3cb2",
            measurementId: "G-R3PT8XZ4ZW"));
  } else {
    await Firebase.initializeApp();
  }
}
