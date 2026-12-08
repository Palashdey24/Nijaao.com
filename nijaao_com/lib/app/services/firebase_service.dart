import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static bool _isInitialized = false;

  static bool get isInitialized => _isInitialized;

  static Future<void> initialize() async {
    try {
      if (kIsWeb) {
        await Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: "AIzaSyNijaaoPlaceholderKeyForWeb123456",
            authDomain: "nijaao-ecommerce.firebaseapp.com",
            projectId: "nijaao-ecommerce",
            storageBucket: "nijaao-ecommerce.appspot.com",
            messagingSenderId: "123456789012",
            appId: "1:123456789012:web:abcdef1234567890",
          ),
        );
      } else {
        await Firebase.initializeApp();
      }
      _isInitialized = true;
      debugPrint("Firebase successfully initialized.");
    } catch (e) {
      debugPrint("Firebase initialization notice: $e. Operating in resilient dev mode.");
      _isInitialized = false;
    }
  }
}
