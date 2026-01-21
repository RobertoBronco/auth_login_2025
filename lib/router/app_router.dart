import 'package:auth_login/app/presentation/pages/adventure_details_page.dart';

import '../app/domain/models/adventure_entity.dart';
import '../app/presentation/pages/adventure_form_page.dart';
import '../core/failures/failure.dart';
import '../core/patterns/command.dart';
import 'package:go_router/go_router.dart';

import '../app/presentation/pages/adventure_home_page.dart';
import '../authentication/domain/models/auth_entities.dart';
import '../authentication/presentation/pages/home.dart';
import '../authentication/presentation/pages/signin_page.dart';
import '../authentication/presentation/pages/signup_page.dart';
import '../authentication/presentation/pages/splash_page.dart';

/// Route names for easier referencing
class AppRouteNames {
  static const authSplash = 'splash';
  static const authLogin = 'login';
  static const authRegister = 'register';
  static const authForgot = 'forgot';
  static const authHome = 'home';

  static const adventureHome = 'adventure_home';
  static const adventureForm = 'adventure_form';
  static const adventureDetails = 'adventure_details';
}

/// Paths to keep URL structure consistent
class AppPaths {
  static const authSplash = '/';
  static const authLogin = '/login';
  static const authRegister = '/register';
  static const authForgot = '/forgot';
  static const authHome = '/home';

  static const adventureHome = '/adventure_home';
  static const adventureForm = '/adventure_form';
  static const adventureDetails = '/adventure_details';
}

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppPaths.authSplash,
    routes: <RouteBase>[
      GoRoute(
        path: AppPaths.authSplash,
        name: AppRouteNames.authSplash,
        pageBuilder:
            (context, state) => const NoTransitionPage(child: SplashPage()),
      ),
      GoRoute(
        path: AppPaths.authLogin,
        name: AppRouteNames.authLogin,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppPaths.authRegister,
        name: AppRouteNames.authRegister,
        builder: (context, state) => const SignupPage(),
      ),
      // GoRoute(
      //   path: AppPaths.forgot,
      //   name: AppRouteNames.forgot,
      //   builder: (context, state) => const ForgotPasswordPage(),
      // ),
      GoRoute(
        path: AppPaths.authHome,
        name: AppRouteNames.authHome,
        builder: (context, state) {
          // Pega o argumento passado via extra
          final session = state.extra as AuthSession;
          return MyHomePage(title: 'Flutter Demo Home Page', session: session);
        },
      ),

      GoRoute(
        path: AppPaths.adventureHome,
        name: AppRouteNames.adventureHome,
        builder: (context, state) {
          return const AdventureHomePage();
        },
      ),

      GoRoute(
        path: AppPaths.adventureForm,
        name: AppRouteNames.adventureForm,
        builder: (context, state) {
          final adventure = state.extra as Adventure?;

          return AdventureFormPage(
            existing: adventure,
          );
        },
      ),

      GoRoute(
        path: AppPaths.adventureDetails,
        name: AppRouteNames.adventureDetails,
        builder: (context, state) {
          final adventure = state.extra as Adventure;
          return AdventureDetailsPage(adventure: adventure);
        },

      ),
    ],
  );
}
