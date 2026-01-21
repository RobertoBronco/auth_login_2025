import '../../../core/typesdef/types_defs.dart';
import '../../domain/models/adventure_entity.dart';
import '../services/i_adventures_service.dart';
import 'i_adventures_repository.dart';

/// Implementação simples do repositório que delega para um [IAdventuresService].
class AdventuresRepositoryImpl implements IAdventuresRepository {
  final IAdventuresService _service;

  AdventuresRepositoryImpl(this._service);

  @override
  Stream<AdventuresListResult> watchAdventures({required String uid}) {
    return _service.watchAdventures(uid: uid);
  }

  @override
  Future<AdventureResult> createAdventure({required Adventure adventure}) {
    return _service.createAdventure(adventure: adventure);
  }

  @override
  Future<VoidResult> updateAdventure({required Adventure adventure}) {
    return _service.updateAdventure(adventure: adventure);
  }

  @override
  Future<VoidResult> deleteAdventure({
    required String uid,
    required String id,
  }) {
    return _service.deleteAdventure(uid: uid, id: id);
  }
}
