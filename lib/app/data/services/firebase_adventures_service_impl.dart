import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../core/failures/failure.dart';
import '../../../core/patterns/result.dart';
import '../../../core/typesdef/types_defs.dart';
import '../../domain/models/adventure_entity.dart';
import '../../domain/models/adventure_mapper.dart';
import 'i_adventures_service.dart';

/// Implementação do IAdventuresService usando Firebase Firestore e Storage.
class FirebaseAdventuresService implements IAdventuresService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  Stream<AdventuresListResult> watchAdventures({required String uid}) {
    try {
      final snapshots = _firestore
          .collection('adventures')
          .where('owner_id', isEqualTo: uid)
          .orderBy('timestamp', descending: true)
          .limit(100)
          .snapshots()
          .map((snapshot) {
            final adventures =
                snapshot.docs
                    .map(
                      (doc) =>
                          AdventureMapper.fromFirestore(doc.id, doc.data()),
                    )
                    .toList();

            return Success<List<Adventure>, Failure>(adventures);
          })
          .handleError((error) {
            return Error<List<Adventure>, Failure>(
              AdventureStreamFailure('Erro ao carregar aventuras: $error'),
            );
          });
      return snapshots;
    } catch (e) {
      // Em caso de erro na configuração do stream
      return Stream.value(
        Error(DefaultFailure('Erro inexperando durante stream: $e')),
      );
    }
  }

  @override
  Future<AdventureResult> createAdventure({
    required Adventure adventure,
  }) async {
    try {
      // Faz upload da foto se existir
      String? photoUrl;
      if (adventure.photoBytes != null) {
        photoUrl = await _uploadPhoto(adventure.uid, adventure.photoBytes!);
      }

      // Cria o documento no Firestore
      final docRef = await _firestore
          .collection('adventures')
          .add(
            AdventureMapper.toFirestore(
              adventure.copyWith(photoUrl: photoUrl, createdAt: DateTime.now()),
            ),
          );

      // Retorna o documento criado
      final doc = await docRef.get();
      final created = AdventureMapper.fromFirestore(doc.id, doc.data()!);
      return Success(created);
    } catch (e) {
      return Error(AdventureCreateFailure(': $e'));
    }
  }

  @override
  Future<VoidResult> updateAdventure({required Adventure adventure}) async {
    try {
      // Verifica se há nova foto
      String? photoUrl = adventure.photoUrl;
      if (adventure.photoBytes != null) {
        if (adventure.photoUrl != null) {
          await _deletePhoto(adventure.photoUrl!);
        }
        photoUrl = await _uploadPhoto(adventure.uid, adventure.photoBytes!);
      }

      // Atualiza o documento
      await _firestore
          .collection('adventures')
          .doc(adventure.id)
          .update(
            AdventureMapper.toFirestore(adventure.copyWith(photoUrl: photoUrl)),
          );

      return const Success(null);
    } catch (e) {
      return Error(AdventureUpdateFailure(': $e'));
    }
  }

  @override
  Future<VoidResult> deleteAdventure({
    required String uid,
    required String id,
  }) async {
    try {
      final doc = await _firestore.collection('adventures').doc(id).get();

      if (doc.exists) {
        final data = doc.data();
        final photoUrl = data?['photo_url'] as String?;

        if (photoUrl != null) {
          await _deletePhoto(photoUrl);
        }

        await _firestore.collection('adventures').doc(id).delete();
      }

      return const Success(null);
    } catch (e) {
      return Error(AdventureDeleteFailure(': $e'));
    }
  }

  /// Faz upload de uma foto para o Firebase Storage e retorna a URL pública.
  Future<String> _uploadPhoto(String uid, Uint8List photoBytes) async {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final path = 'adventures/$uid/$timestamp.jpg';
    final ref = _storage.ref().child(path);

    await ref.putData(photoBytes, SettableMetadata(contentType: 'image/jpeg'));

    return await ref.getDownloadURL();
  }

  /// Exclui uma foto do Firebase Storage a partir da URL de download.
  Future<void> _deletePhoto(String photoUrl) async {
    try {
      final ref = _storage.refFromURL(photoUrl);
      await ref.delete();
    } catch (_) {
      // Ignora falhas de exclusão (arquivo já removido, inexistente, etc.)
    }
  }
}
