import 'package:auth_login/domain/models/auth_entities.dart';
import 'package:auth_login/presentation/pages/signup_page.dart';

import '../presentation/pages/home.dart';
import '../presentation/pages/login_page.dart';
import '../presentation/pages/splash_page.dart';
import 'package:go_router/go_router.dart';

/// Route names for easier referencing
class AppRouteNames {
  static const splash = 'splash';
  static const login = 'login';
  static const register = 'register';
  static const forgot = 'forgot';
  static const home = 'home';
}

/// Paths to keep URL structure consistent
class AppPaths {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const forgot = '/forgot';
  static const home = '/home';
}

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: AppPaths.splash,
    routes: <RouteBase>[
      GoRoute(
        path: AppPaths.splash,
        name: AppRouteNames.splash,
        pageBuilder:
            (context, state) => const NoTransitionPage(child: SplashPage()),
      ),
      GoRoute(
        path: AppPaths.login,
        name: AppRouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppPaths.register,
        name: AppRouteNames.register,
        builder: (context, state) => const SignupPage(),
      ),
      // GoRoute(
      //   path: AppPaths.forgot,
      //   name: AppRouteNames.forgot,
      //   builder: (context, state) => const ForgotPasswordPage(),
      // ),
      GoRoute(
        path: AppPaths.home,
        name: AppRouteNames.home,
        builder: (context, state) {
          // Pega o argumento passado via extra
          final session = state.extra as AuthSession;
          return MyHomePage(
            title: 'Flutter Demo Home Page',
            session: session,
          );
        },
      ),
    ],
  );
}
