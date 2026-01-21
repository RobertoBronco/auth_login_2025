import '../../../core/typesdef/types_defs.dart';

/// Facade para agrupar os use cases de aventuras quando necessário.
abstract interface class IAdventureUseCaseFacade {
  Stream<AdventuresListResult> watchAdventures(AdventureUidParams params);

  Future<AdventureResult> createAdventure(AdventureParams params);

  Future<VoidResult> updateAdventure(AdventureParams params);

  Future<VoidResult> deleteAdventure(DeleteAdventureParams params);

}
