import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../../authentication/presentation/controllers/auth_session_viewmodel.dart';
import '../../../core/di/injector.dart';
import '../../../router/app_router.dart';
import '../../domain/models/adventure_entity.dart';
import '../controllers/adventure_list_viewmodel.dart';

class AdventureHomePage extends StatefulWidget {
  const AdventureHomePage({super.key});

  @override
  State<AdventureHomePage> createState() => _AdventureHomePageState();
}

class _AdventureHomePageState extends State<AdventureHomePage> {
  List<Adventure> _adventures = [];
  late final AdventureListVM _adventureListVM;
  late final AuthViewModel _authViewModel;

  @override
  void initState() {
    _authViewModel = injector.get<AuthViewModel>();
    _adventureListVM = injector.get<AdventureListVM>();

    // _adventures = [
    //   Adventure(
    //     uid: '123',
    //     id: '1',
    //     title: 'Aventura na Montanha',
    //     description: 'Uma emocionante jornada pelas montanhas.',
    //     createdAt: DateTime.now(),
    //     timestamp: DateTime.now(),
    //   ),
    //   Adventure(
    //     uid: '123',
    //     id: '1',
    //     title: 'Aventura na Montanha',
    //     description: 'Uma emocionante jornada pelas montanhas.',
    //     createdAt: DateTime.now(),
    //     timestamp: DateTime.now(),
    //   ),
    //   Adventure(
    //     uid: '123',
    //     id: '1',
    //     title: 'Aventura na Montanha',
    //     description: 'Uma emocionante jornada pelas montanhas.',
    //     createdAt: DateTime.now(),
    //     timestamp: DateTime.now(),
    //   ),
    //   Adventure(
    //     uid: '123',
    //     id: '1',
    //     title: 'Aventura na Montanha',
    //     description: 'Uma emocionante jornada pelas montanhas.',
    //     createdAt: DateTime.now(),
    //     timestamp: DateTime.now(),
    //   ),
    // ];
    super.initState();
  }

  void _showSnackBar(String message, {bool isError = false}) {
    final color = isError ? Colors.redAccent : Colors.green;
    final icon = isError ? Icons.error_outline : Icons.check_circle_outline;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Minhas Aventuras'),
        centerTitle: true,
        backgroundColor: colorScheme.primary,
        //foregroundColor: colorScheme.onPrimary,
        actions: [
          IconButton(
            tooltip: 'Sair',
            onPressed: () async {
              await _authViewModel.commands.signOutCommand.execute();
              if (context.mounted) {
                context.goNamed(AppRouteNames.authLogin);
              }
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final result = await context.pushNamed(AppRouteNames.adventureForm);

          if (result is Adventure && context.mounted) {
            _showSnackBar('Aventura adicionada com sucesso!');
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Nova'),
      ),
      body: Watch((context) {
        _adventures = _adventureListVM.state.adventures.value;

        return _adventures.isEmpty
            ? const _EmptyState()
            : _AdventuresListView(adventures: _adventures);
      }),
    );
  }
}

class _AdventuresListView extends StatelessWidget {
  const _AdventuresListView({required List<Adventure> adventures})
    : _adventures = adventures;

  final List<Adventure> _adventures;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10.0, left: 10.0, right: 10.0),
      child: ListView.separated(
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemCount: _adventures.length,
        itemBuilder: (context, index) {
          final adventure = _adventures[index];
          final isEven = index.isEven;

          return _AdventureTile(a: adventure, isEven: isEven);
        },
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.explore, size: 82),
            const SizedBox(height: 12),
            Text(
              'Comece registrando sua primeira aventura!',
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _AdventureTile extends StatelessWidget {
  final Adventure a;
  final bool isEven;
  const _AdventureTile({required this.a, this.isEven = true});

  @override
  Widget build(BuildContext context) {
    var bgColor =
        isEven
            ? Theme.of(context).colorScheme.onPrimary
            : Theme.of(context).colorScheme.surface;
    return InkWell(
      onTap:() {
        context.pushNamed(
          AppRouteNames.adventureDetails,
          extra: a,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
          ),
        ),
        child: Row(
          children: [
            _Thumb(adventure: a),
            // _Thumb(bytes: a.photoBytes),
            const SizedBox(width: 12),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      a.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _formatDate(a.timestamp),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: 'Editar',
              onPressed: () async {
                final result = await context.pushNamed(
                  AppRouteNames.adventureForm,
                  extra: a,
                );

                if (result is Adventure && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Colors.green,
                      content: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.green),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text('Aventura alterada com sucesso!'),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },

              icon: const Icon(Icons.edit, color: Colors.indigo),
            ),
            IconButton(
              tooltip: 'Excluir',
              onPressed: () async {
                final vm = injector.get<AdventureListVM>();
                // print('entrou exclusao 1');
                await vm.commands.deleteAdventure(a.uid, a.id);
                print('entrou exclusao 2');
                if (vm.commands.deleteAdventureCommand.isSuccess.value) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Aventura excluída.')),
                  );
                }
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }
}

class _Thumb extends StatelessWidget {
  // final Uint8List? bytes;
  final Adventure adventure;
  const _Thumb({required this.adventure});

  @override
  Widget build(BuildContext context) {
    var a = adventure;
    final size = 72.0;
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(16),
        bottomLeft: Radius.circular(16),
      ),
      child: Container(
        width: size,
        height: size,
        color: Theme.of(context).colorScheme.primaryContainer,
        child:
            a.photoBytes != null
                ? Image.memory(a.photoBytes!, fit: BoxFit.cover)
                : (a.photoUrl != null
                    ? Image.network(a.photoUrl!, fit: BoxFit.cover)
                    : const Icon(Icons.photo, color: Colors.white)),
        // child:
        //     bytes == null
        //         ? const Icon(Icons.photo, color: Colors.white)
        //         : Image.memory(bytes!, fit: BoxFit.cover),
      ),
    );
  }
}
