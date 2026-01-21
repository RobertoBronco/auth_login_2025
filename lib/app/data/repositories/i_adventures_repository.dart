import '../../../core/typesdef/types_defs.dart';
import '../../domain/models/adventure_entity.dart';

/// Interface do repositório de aventuras.
///
abstract class IAdventuresRepository {
  /// Observa a lista de aventuras do usuário [uid].
  Stream<AdventuresListResult> watchAdventures({required String uid});

  /// Cria uma nova aventura e retorna o modelo criado com ID.
  Future<AdventureResult> createAdventure({required Adventure adventure});

  /// Atualiza uma aventura existente.
  Future<VoidResult> updateAdventure({required Adventure adventure});

  /// Exclui uma aventura (e mídias associadas) identificada por [id]
  /// pertencente ao usuário [uid].
  Future<VoidResult> deleteAdventure({required String uid, required String id});
}
