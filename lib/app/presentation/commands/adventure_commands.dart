import 'dart:async';

import 'package:signals_flutter/signals_flutter.dart';

import '../../../core/failures/failure.dart';
import '../../../core/patterns/command.dart';
import '../../../core/patterns/result.dart';
import '../../../core/typesdef/types_defs.dart';
import '../../domain/facades/i_adventure_use_case_facade.dart';
import '../../domain/models/adventure_entity.dart';

final class CreateAdventureCommand
    extends ParameterizedCommand<Adventure, Failure, AdventureParams> {
  final IAdventureUseCaseFacade _adventureUseCaseFacade;

  CreateAdventureCommand(this._adventureUseCaseFacade);

  @override
  Future<AdventureResult> execute() async {
    if (parameter == null) {
      return Error(
        InvalidInputFailure('Parâmetros de criação de aventura inválidos.'),
      );
    }

    return await _adventureUseCaseFacade.createAdventure(parameter!);
  }
}

final class UpdateAdventureCommand
    extends ParameterizedCommand<void, Failure, AdventureParams> {
  final IAdventureUseCaseFacade _adventureUseCaseFacade;

  UpdateAdventureCommand(this._adventureUseCaseFacade);

  @override
  Future<VoidResult> execute() async {
    if (parameter == null) {
      return Error(
        InvalidInputFailure('Parâmetros de atualização de aventura inválidos.'),
      );
    }

    return await _adventureUseCaseFacade.updateAdventure(parameter!);
  }
}

final class DeleteAdventureCommand
    extends ParameterizedCommand<void, Failure, DeleteAdventureParams> {
  final IAdventureUseCaseFacade _adventureUseCaseFacade;

  DeleteAdventureCommand(this._adventureUseCaseFacade);

  @override
  Future<VoidResult> execute() async {
    print('clamou exclusao');
    if (parameter == null || parameter!.uid.isEmpty || parameter!.id.isEmpty) {
      return Error(
        InvalidInputFailure('Parâmetros de exclusão de aventura inválidos.'),
      );
    }

    return await _adventureUseCaseFacade.deleteAdventure(parameter!);
  }
}

final class WatchAdventuresCommand {
  final IAdventureUseCaseFacade _adventureUseCaseFacade;
  StreamSubscription? _subscription;

  // Estados reativos
  final _isWatching = signal(false);
  final _adventures = signal<List<Adventure>>([]);
  final _error = signal<Failure?>(null);

  // Getters públicos (readonly)
  ReadonlySignal<bool> get isWatching => _isWatching.readonly();
  ReadonlySignal<List<Adventure>> get adventures => _adventures.readonly();
  ReadonlySignal<Failure?> get error => _error.readonly();

  // Computed signals
  late final hasError = computed(() => _error.value != null);
  late final isEmpty = computed(() => _adventures.value.isEmpty);

  WatchAdventuresCommand(this._adventureUseCaseFacade);

  /// Executa o caso de uso e escuta o stream de aventuras
  void execute(AdventureUidParams params) {
    // Evita observações duplicadas
    if (_isWatching.value) return;

    if (params.uid.isEmpty) {
      _error.value = InvalidInputFailure('Parâmetros de login inválidos.');
      return;
    }

    _isWatching.value = true;
    _error.value = null;

    _subscription = _adventureUseCaseFacade
        .watchAdventures(params)
        .listen(
          (result) {
            result.fold(
              onSuccess: (adventureList) {
                _adventures.value = adventureList;
                _error.value = null;
              },
              onFailure: (error) {
                _error.value = error;
              },
            );
          },
          onError: (err) {
            _error.value = DefaultFailure(err.toString());
          },
          onDone: () => _isWatching.value = false,
        );
  }

  /// Cancela a assinatura do stream
  void cancel({bool clearData = false}) {
    _subscription?.cancel();
    _subscription = null;
    _isWatching.value = false;
    if (clearData) _adventures.value = [];
  }

  void dispose() => cancel();
}
