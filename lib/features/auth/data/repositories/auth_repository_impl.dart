import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/firebase_auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDataSource);

  final FirebaseAuthRemoteDataSource _remoteDataSource;

  @override
  Stream<AppUser?> authStateChanges() {
    return _remoteDataSource.authStateChanges().map(_mapUser);
  }

  @override
  AppUser? currentUser() => _mapUser(_remoteDataSource.currentUser());

  @override
  Future<AppUser> signInWithGoogle() async {
    final user = await _remoteDataSource.signInWithGoogle();
    return _mapUser(user)!;
  }

  @override
  Future<void> signOut() => _remoteDataSource.signOut();

  AppUser? _mapUser(User? user) {
    if (user == null) return null;
    return AppUser(
      id: user.uid,
      email: user.email ?? '',
      displayName: user.displayName,
      photoUrl: user.photoURL,
    );
  }
}
