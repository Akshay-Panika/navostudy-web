
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../model/auth_model.dart';

class AuthService {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  Future<void>? _googleInitialization;

  Future<void> _initializeGoogle() {
    if (kIsWeb) return Future<void>.value();

    return _googleInitialization ??= _googleSignIn.initialize();
  }

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges =>
      _firebaseAuth.authStateChanges();

  Future<AuthModel?> signInWithGoogle(AuthRole role) async {
    try {
      UserCredential credential;

      if (kIsWeb) {
        // WEB: Firebase Google Popup
        final GoogleAuthProvider provider = GoogleAuthProvider();

        provider.addScope('email');

        credential = await _firebaseAuth.signInWithPopup(provider);
      } else {
        // ANDROID / IOS: Native Google Sign-In
        await _initializeGoogle();

        final GoogleSignInAccount googleUser =
        await _googleSignIn.authenticate();

        final GoogleSignInAuthentication googleAuth =
            googleUser.authentication;

        final String? idToken = googleAuth.idToken;

        if (idToken == null || idToken.isEmpty) {
          throw Exception(
            'Google authentication token was not received.',
          );
        }

        final OAuthCredential googleCredential =
        GoogleAuthProvider.credential(
          idToken: idToken,
        );

        credential = await _firebaseAuth.signInWithCredential(
          googleCredential,
        );
      }

      final User? user = credential.user;

      if (user == null) {
        throw Exception('Unable to retrieve authenticated user.');
      }

      final String? firebaseIdToken = await user.getIdToken();

      return AuthModel.fromFirebase(
        uid: user.uid,
        name: user.displayName ?? 'NavoStudy User',
        email: user.email ?? '',
        photoUrl: user.photoURL,
        idToken: firebaseIdToken,
        role: role,
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(_getFirebaseError(e.code));
    } catch (e) {
      if (e is GoogleSignInException) {
        if (e.code == GoogleSignInExceptionCode.canceled) {
          return null;
        }
      }

      rethrow;
    }
  }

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

      case 'user-disabled':
        return 'This account has been disabled.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      default:
        return 'Authentication failed. Please try again.';
    }
  }
}
