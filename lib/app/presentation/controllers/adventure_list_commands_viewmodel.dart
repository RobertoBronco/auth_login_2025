import 'dart:async';

import '../../domain/models/adventure_entity.dart';
import '../commands/adventure_commands.dart';
import 'adventure_list_state_viewmodel.dart';
import '../../../authentication/presentation/controllers/auth_session_viewmodel.dart';

import '../../../core/failures/failure.dart';
import '../../../core/patterns/command.dart';
import 'package:signals_flutter/signals_flutter.dart';

class AdventureListCommandsVM {
  final AdventuresListStateVM state;
  final AuthViewModel session;
  final CreateAdventureCommand _createAdventureCommand;
  final UpdateAdventureCommand _updateAdventureCommand;
  final DeleteAdventureCommand _deleteAdventureCommand;
  final WatchAdventuresCommand _watchAdventuresCommand;

  Adventure? _currentAdventure;
  int _lastAccessedIndex = -1;

  AdventureListCommandsVM({
    required this.state,
    required this.session,
    required CreateAdventureCommand createAdventureCommand,
    required UpdateAdventureCommand updateAdventureCommand,
    required DeleteAdventureCommand deleteAdventureCommand,
    required WatchAdventuresCommand watchAdventuresCommand,
  }) : _createAdventureCommand = createAdventureCommand,
       _updateAdventureCommand = updateAdventureCommand,
       _deleteAdventureCommand = deleteAdventureCommand,
       _watchAdventuresCommand = watchAdventuresCommand {
    // Efeito reativo: observa mudanças na sessão
    effect(() {
      final currentUserId = session.session.session.value?.user.id;
      if (currentUserId != null) {
        _watchAdventuresCommand.execute((uid: currentUserId));
        state.adventures.value = _watchAdventuresCommand.adventures.value;
      } else {
        _watchAdventuresCommand.cancel(clearData: true);
      }
    });

    // --- Sincroniza as aventuras do WatchCommand com o estado global ---
    effect(() {
      state.adventures.value = _watchAdventuresCommand.adventures.value;
    });

    // Observadores que reagem automaticamente ao término dos comandos
    _observeAdventureCreating();
    _observeAdventureUpdating();
    _observeAdventureDeleting();
  }

  // ========================================================
  //   GETTERS PARA WIDGETS USAREM DIRETAMENTE OS COMANDOS
  // ========================================================
  CreateAdventureCommand get createAdventureCommand => _createAdventureCommand;
  UpdateAdventureCommand get updateAdventureCommand => _updateAdventureCommand;
  DeleteAdventureCommand get deleteAdventureCommand => _deleteAdventureCommand;
  WatchAdventuresCommand get watchAdventuresCommand => _watchAdventuresCommand;

  // ========================================================
  //   MÉTODOS PÚBLICOS (CHAMADOS PELOS WIDGETS)
  //   que disparam os commands
  // ========================================================

  /// cria uma nova aventura
  Future<void> createAdventure(Adventure adventure) async {
    state.clearMessage();
    await _createAdventureCommand.executeWith((
      adventure: adventure,
    )); // dispara o comando
  }

  /// atualiza uma aventura existente
  Future<void> updateAdventure(Adventure adventure) async {
    state.clearMessage();
    _currentAdventure = adventure.copyWith();
    _lastAccessedIndex = state.adventures.value.indexWhere(
      (adv) => adv.id == adventure.id,
    );
    await _updateAdventureCommand.executeWith((
      adventure: adventure,
    )); // dispara o comando
  }

  /// exclui uma aventura existente
  Future<void> deleteAdventure(String uid, String id) async {
    state.clearMessage();
    _currentAdventure = state.adventures.value.firstWhere(
      (adv) => adv.id == id,
    );
    _lastAccessedIndex = state.adventures.value.indexWhere(
      (adv) => adv.id == id,
    );

    await _deleteAdventureCommand.executeWith((
      uid: uid,
      id: id,
    )); // dispara o comando
  }

  // ========================================================
  //   MÉTODO GENÉRICO DE OBSERVAÇÃO DE COMANDOS
  // ========================================================
  void _observeCommand<T>(
    Command<T, Failure> command, {
    required void Function(T data) onSuccess,
    void Function(Failure err)? onFailure,
  }) {
    effect(() {
      // 1) Ignora enquanto está executando
      if (command.isExecuting.value) return;

      // 2) Ignora até existir um resultado
      final result = command.result.value;
      if (result == null) return;

      // 3) Sucesso ou falha
      result.fold(
        onSuccess: (data) {
          state.clearMessage(); // sempre limpa erros em sucesso
          onSuccess(data); // ação específica para esse comando
        },
        onFailure: (err) {
          state.setMessage(err.msg); // registra o erro no estado
          if (onFailure != null) onFailure(err);
        },
      );
    });
  }

  // ========================================================
  //   OBSERVERS ESPECÍFICOS
  // ========================================================
  // Criar uma nova aventura
  void _observeAdventureCreating() {
    _observeCommand<Adventure>(
      _createAdventureCommand,
      onSuccess: (adventure) {
        print("entrou na inclusao");
        state.adventures.value = [...state.adventures.value, adventure];
      },
      onFailure: (err) {
        state.setMessage(err.msg);
      },
    );
  }

  void _observeAdventureUpdating() {
    _observeCommand<void>(
      _updateAdventureCommand,
      onSuccess: (_) {
        final updated = List<Adventure>.from(state.adventures.value);
        updated[_lastAccessedIndex] = _currentAdventure!;
        state.adventures.value = updated;
        _lastAccessedIndex = -1;
        _currentAdventure = null;
      },
      onFailure: (err) {
        state.setMessage(err.msg);
      },
    );
  }

  void _observeAdventureDeleting() {
    _observeCommand<void>(
      _deleteAdventureCommand,
      onSuccess: (_) {
        // final updated = List<Adventure>.from(state.adventures.value);
        // updated.removeAt(_lastAccessedIndex);
        // state.adventures.value = updated;
        _lastAccessedIndex = -1;
        _currentAdventure = null;
      },
      onFailure: (err) {
        state.setMessage(err.msg);
      },
    );
  }

  void dispose() {
    _watchAdventuresCommand.dispose();
  }
}
