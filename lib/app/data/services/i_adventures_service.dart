import '../../domain/models/adventure_entity.dart';
import '../../../core/typesdef/types_defs.dart';


/// Abstração para o acesso a dados de aventuras.
abstract class IAdventuresService {

  /// Fornece um fluxo (stream) de aventuras do [uid], ordenadas por data/hora em ordem decrescente.
  Stream<AdventuresListResult> watchAdventures({required String uid});

  /// Cria uma nova aventura e retorna o modelo criado com o respectivo ID.
  Future<AdventureResult> createAdventure({required Adventure adventure});

  /// Atualiza uma aventura existente pelo ID (o [uid] deve corresponder ao proprietário).
  Future<VoidResult> updateAdventure({required Adventure adventure});

  /// Exclui uma aventura pelo ID e remove quaisquer mídias associadas.
  Future<VoidResult> deleteAdventure({required String uid, required String id});
}
