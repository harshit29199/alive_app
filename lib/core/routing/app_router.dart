import 'package:flutter/material.dart';

import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

class AppRouter {
  AppRouter(this._authRepository);

  static const splash = '/';
  static const login = '/login';
  static const home = '/home';

  final AuthRepository _authRepository;

  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) =>
          _pageFor(settings.name),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: child,
        );
      },
    );
  }

  Widget _pageFor(String? route) {
    switch (route) {
      case login:
        return LoginPage(authRepository: _authRepository);
      case home:
        return const HomePage();
      case splash:
      default:
        return SplashPage(authRepository: _authRepository);
    }
  }
}
