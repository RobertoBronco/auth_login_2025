import 'package:auth_login/core/di/injector.dart';
import 'package:auth_login/presentation/controllers/auth_session_viewmodel.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../widgets/auth_text_form_field.dart';
import '../widgets/social_login_buttons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../domain/models/auth_entities.dart';
import '../../router/auth_router.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb;

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.session});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;
  final AuthSession session;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final AuthViewModel authController;
  @override
  void initState() {
    authController = injector.get<AuthViewModel>();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // User info section
            if (widget.session != null) ...[
              CircleAvatar(
                radius: 36,
                child: Text(
                  (widget.session!.user.name.isNotEmpty
                          ? widget.session!.user.name[0]
                          : '?')
                      .toUpperCase(),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.session!.user.name,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 6),
              Text(
                widget.session!.user.email,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 18),
            ] else ...[
              SocialLoginButtons(
                onGoogle: () {},
                onFacebook: () {},
                onApple: () {},
              ),
              const SizedBox(height: 12),
            ],
            Watch((context) {
              final isRunning =
                  authController.commands.signOutCommand.isExecuting.value;

              return ElevatedButton(
                onPressed: () async {
                  await authController.commands.signOut();
                  context.goNamed(AppRouteNames.login);
                },
                child:
                    isRunning
                        ? const CircularProgressIndicator()
                        : const Text('Desconectar'),
              );
            }),

            ElevatedButton(
              onPressed: () async {
                await authController.commands.signOut();
                context.goNamed(AppRouteNames.login);
              },
              child: Text('Desconectar'),
            ),
          ],
        ),
      ),
    );
  }
}
