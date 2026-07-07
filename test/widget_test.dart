import 'package:alive_app/features/auth/domain/entities/app_user.dart';
import 'package:alive_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:alive_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAuthRepository implements AuthRepository {
  @override
  Stream<AppUser?> authStateChanges() => Stream<AppUser?>.value(null);

  @override
  AppUser? currentUser() => null;

  @override
  Future<AppUser> signInWithGoogle() {
    return Future<AppUser>.value(
      const AppUser(id: '1', email: 'test@example.com'),
    );
  }

  @override
  Future<void> signOut() => Future<void>.value();
}

void main() {
  testWidgets('navigates from splash to login', (tester) async {
    await tester.pumpWidget(AliveApp(authRepository: _FakeAuthRepository()));
    await tester.pump(const Duration(milliseconds: 2200));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back! 👋'), findsOneWidget);
  });
}
