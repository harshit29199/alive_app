import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/config/firebase_config.dart';

class FirebaseAuthRemoteDataSource {
  FirebaseAuthRemoteDataSource({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth? _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  bool _googleInitialized = false;

  FirebaseAuth get _auth => _firebaseAuth ?? FirebaseAuth.instance;

  Stream<User?> authStateChanges() {
    if (!FirebaseConfig.isConfigured) {
      return const Stream<User?>.empty();
    }
    return _auth.authStateChanges();
  }

  User? currentUser() {
    if (!FirebaseConfig.isConfigured) return null;
    return _auth.currentUser;
  }

  Future<User> signInWithGoogle() async {
    if (!FirebaseConfig.isConfigured) {
      throw StateError(
        'Firebase is not configured yet. Run flutterfire configure and replace firebase_options.dart.',
      );
    }

    if (!_googleInitialized) {
      await _googleSignIn.initialize();
      _googleInitialized = true;
    }

    if (!_googleSignIn.supportsAuthenticate()) {
      throw UnsupportedError(
        'This platform needs the Google Sign-In SDK rendered button flow.',
      );
    }

    final googleUser = await _googleSignIn.authenticate();
    final googleAuth = googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    final user = userCredential.user;
    if (user == null) {
      throw StateError('Google sign-in completed without a Firebase user.');
    }
    return user;
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    if (FirebaseConfig.isConfigured) {
      await _auth.signOut();
    }
  }
}
