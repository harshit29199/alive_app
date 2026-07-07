import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'core/config/firebase_config.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/data/datasources/firebase_auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (FirebaseConfig.isConfigured) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  final AuthRepository authRepository = AuthRepositoryImpl(
    FirebaseAuthRemoteDataSource(),
  );

  runApp(AliveApp(authRepository: authRepository));
}

class AliveApp extends StatelessWidget {
  const AliveApp({required this.authRepository, super.key});

  final AuthRepository authRepository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Alive',
      theme: AppTheme.light,
      initialRoute: AppRouter.splash,
      onGenerateRoute: AppRouter(authRepository).onGenerateRoute,
    );
  }
}
