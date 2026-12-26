import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/auth_model.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void>? _googleInitialization;

  static const String webClientId =
      '722033756140-8mjtki4rtncpsbn3h2irtsnqn7ndraar.apps.googleusercontent.com';

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<void> _initializeGoogle() {
    if (kIsWeb) return Future<void>.value();

    return _googleInitialization ??= _googleSignIn.initialize(
      serverClientId: webClientId,
    );
  }

  // --------------------------------------------------
  // GOOGLE SIGN IN
  // --------------------------------------------------

  Future<AuthModel?> signInWithGoogle(AuthRole role) async {
    try {
      UserCredential credential;

      if (kIsWeb) {
        final GoogleAuthProvider provider = GoogleAuthProvider();

        provider.addScope('email');
        provider.setCustomParameters({'prompt': 'select_account'});

        credential = await _firebaseAuth.signInWithPopup(provider);
      } else {
        await _initializeGoogle();

        final GoogleSignInAccount googleUser =
        await _googleSignIn.authenticate();

        final String? idToken = googleUser.authentication.idToken;

        if (idToken == null || idToken.isEmpty) {
          throw Exception('Google authentication token was not received.');
        }

        credential = await _firebaseAuth.signInWithCredential(
          GoogleAuthProvider.credential(idToken: idToken),
        );
      }

      final User? firebaseUser = credential.user;

      if (firebaseUser == null) {
        throw Exception('Unable to retrieve authenticated user.');
      }

      final String? firebaseIdToken = await firebaseUser.getIdToken();

      return AuthModel.fromFirebase(
        uid: firebaseUser.uid,
        name: firebaseUser.displayName ?? 'NavoStudy User',
        email: firebaseUser.email ?? '',
        photoUrl: firebaseUser.photoURL,
        idToken: firebaseIdToken,
        role: role,
      );
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase auth error: ${e.code} ${e.message}');
      throw Exception(_getFirebaseError(e.code));
    } catch (e) {
      debugPrint('Google sign-in error: $e');

      if (e is GoogleSignInException &&
          e.code == GoogleSignInExceptionCode.canceled) {
        return null;
      }

      rethrow;
    }
  }

  // --------------------------------------------------
  // CHECK EXISTING PROFILE
  // --------------------------------------------------

  Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('profile_$uid');

    if (data == null) return null;

    return jsonDecode(data) as Map<String, dynamic>;
  }

  // --------------------------------------------------
  // SAVE STUDENT / SCHOOL PROFILE
  // --------------------------------------------------

  Future<void> saveUserProfile({
    required AuthModel user,
    required Map<String, dynamic> formData,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final String now = DateTime.now().toIso8601String();

    final Map<String, dynamic> profile = {
      ...user.toJson(),
      ...formData,
      'uid': user.uid,
      'email': user.email,
      'role': user.role.name,
      'photo_url': user.photoUrl,
      'is_profile_completed': true,
      'created_at': now,
      'updated_at': now,
    };

    await prefs.setString('profile_${user.uid}', jsonEncode(profile));
  }

  // --------------------------------------------------
  // LOGOUT
  // --------------------------------------------------

  Future<void> signOut() async {
    try {
      if (!kIsWeb) {
        await _initializeGoogle();
        await _googleSignIn.signOut();
      }

      await _firebaseAuth.signOut();
    } catch (e) {
      throw Exception('Unable to sign out: $e');
    }
  }

  // --------------------------------------------------
  // FIREBASE ERRORS
  // --------------------------------------------------

  String _getFirebaseError(String code) {
    switch (code) {
      case 'account-exists-with-different-credential':
        return 'This email is already registered with another login method.';
      case 'invalid-credential':
        return 'Your Google authentication credential is invalid.';
      case 'network-request-failed':
        return 'Please check your internet connection.';
      case 'popup-closed-by-user':
        return 'Google sign-in was cancelled.';
      case 'popup-blocked':
        return 'Please allow popups to continue with Google.';
      case 'unauthorized-domain':
        return 'This domain is not authorized in Firebase Authentication.';
      case 'operation-not-allowed':
        return 'Google sign-in is not enabled in Firebase.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';
      default:
        return 'Authentication failed ($code). Please try again.';
    }
  }
}