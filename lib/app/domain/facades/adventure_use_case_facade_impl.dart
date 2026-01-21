import '../../../core/typesdef/types_defs.dart';
import '../usecases/i_adventure_usecases.dart';
import 'i_adventure_use_case_facade.dart';

/// Implementação da facade de usecases de aventuras.
/// Recebe via DI as interfaces dos usecases e delega para elas.
class AdventureUseCaseFacadeImpl implements IAdventureUseCaseFacade {
  final ICreateAdventureUseCase _createAdventureUseCase;
  final IWatchAdventuresUseCase _watchAdventuresUseCase;
  final IUpdateAdventureUseCase _updateAdventureUseCase;
  final IDeleteAdventureUseCase _deleteAdventureUseCase;

  AdventureUseCaseFacadeImpl({
    required ICreateAdventureUseCase createAdventureUseCase,
    required IWatchAdventuresUseCase watchAdventuresUseCase,
    required IUpdateAdventureUseCase updateAdventureUseCase,
    required IDeleteAdventureUseCase deleteAdventureUseCase,
  }) : _createAdventureUseCase = createAdventureUseCase,
       _watchAdventuresUseCase = watchAdventuresUseCase,
       _updateAdventureUseCase = updateAdventureUseCase,
       _deleteAdventureUseCase = deleteAdventureUseCase;

  @override
  Future<AdventureResult> createAdventure(AdventureParams params) {
    return _createAdventureUseCase(params);
  }

  @override
  Future<VoidResult> deleteAdventure(DeleteAdventureParams params) {
    return _deleteAdventureUseCase(params);
  }

  @override
  Future<VoidResult> updateAdventure(AdventureParams params) {
    return _updateAdventureUseCase(params);
  }

  @override
  Stream<AdventuresListResult> watchAdventures(AdventureUidParams params) {
    return _watchAdventuresUseCase(params);
  }
}
