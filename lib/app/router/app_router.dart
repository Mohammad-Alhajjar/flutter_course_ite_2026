import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/storage/app_preferences.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/home/presentation/pages/main_shell_page.dart';
import '../../features/onboarding/presentation/cubit/onboarding_cubit.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';

/// Centralized route names and route builder for BookNest.
abstract final class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

  static Route<dynamic> onGenerateRoute(
    RouteSettings settings, {
    required AppPreferences preferences,
    required bool onboardingCompleted,
  }) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => SplashPage(
            onFinished: () {
              final target = onboardingCompleted ? login : onboarding;
              Navigator.of(context).pushReplacementNamed(target);
            },
          ),
        );
      case onboarding:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => BlocProvider(
            create: (_) => OnboardingCubit(preferences),
            child: OnboardingPage(
              onCompleted: () =>
                  Navigator.of(context).pushReplacementNamed(login),
            ),
          ),
        );
      case login:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => LoginPage(
            onAuthenticated: () =>
                Navigator.of(context).pushReplacementNamed(home),
            onOpenRegister: () => Navigator.of(context).pushNamed(register),
          ),
        );
      case register:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => RegisterPage(
            onRegistered: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(home, (_) => false),
          ),
        );
      case home:
      default:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => MainShellPage(
            onSignedOut: () => Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(login, (_) => false),
          ),
        );
    }
  }
}
