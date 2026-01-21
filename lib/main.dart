import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:signals_flutter/signals_flutter.dart';

import 'authentication/data/services/remote/i_auth_service.dart';
import 'core/di/injector.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_controller.dart';
import 'firebase_options.dart';
import 'router/app_router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await FirebaseAuth.instance.createUserWithEmailAndPassword(
  //   email: 'jojocae@gmail.com',
  //   password: '123456',
  // );

  setupDependencyInjection();
  // Obtém instância do serviço de autenticação
  final authService = injector.get<IAuthService>();

  // verifica sessão armazenada localmente
  // await authService.signIn( 'jojocae@gmail.com','123456');
  await authService.initSession();

  final themeController = injector.get<ThemeController>();

  runApp(
    Watch(
      (_) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Login Auth',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: themeController.themeMode.value,
        //home: const MyHomePage(title: 'Flutter Demo Home Page'),
        routerConfig: AppRouter.router,
      ),
    ),
  );
}
