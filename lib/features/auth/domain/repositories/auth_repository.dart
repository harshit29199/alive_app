import '../entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> authStateChanges();
  AppUser? currentUser();
  Future<AppUser> signInWithGoogle();
  Future<void> signOut();
}
