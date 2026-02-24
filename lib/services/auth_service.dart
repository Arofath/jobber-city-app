import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  // Singleton pattern
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Stream<GoogleSignInAuthenticationEvent> get authEvents =>
      _googleSignIn.authenticationEvents;

  /// Initialize and Trigger Google Sign-In
  Future<void> signIn() async {
    try {
      // 1. You MUST initialize with your serverClientId from Firebase/Google Cloud
      await _googleSignIn.initialize(
        serverClientId:
            '758938555394-ji6bjrg6fmqnl9gst9m307g4qdf3co79.apps.googleusercontent.com',
      );

      // 2. Check if the platform supports the new authentication method
      if (_googleSignIn.supportsAuthenticate()) {
        // 3. Trigger the sign-in flow
        await _googleSignIn.authenticate();
      } else {
        throw Exception("Google Sign-In is not supported on this device.");
      }
    } catch (e) {
      debugPrint("AuthService Sign-In Error: $e");
      rethrow;
    }
  }

  /// Sign out from Google
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      await _googleSignIn.disconnect();
    } catch (e) {
      debugPrint("AuthService Sign-Out Error: $e");
      rethrow;
    }
  }
}
