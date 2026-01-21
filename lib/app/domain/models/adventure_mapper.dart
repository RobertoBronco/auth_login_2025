import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:latlong2/latlong.dart' show LatLng;

import 'adventure_entity.dart';

/// Classe responsável por converter dados entre o modelo de domínio [Adventure]
/// e diferentes formatos de armazenamento.
///
/// Atualmente oferece métodos para Firestore, mas pode ser expandida futuramente
/// para outros formatos (ex: JSON, SQLite, Isar, REST API, etc.).
class AdventureMapper {
  /// Converte um documento do Firestore em uma instância de [Adventure].
  static Adventure fromFirestore(String id, Map<String, dynamic> data) {
    final locationField = data['location'];
    GeoPoint? geoPoint;

    if (locationField is GeoPoint) {
      geoPoint = locationField;
    } else if (locationField is Map<String, dynamic>) {
      final lat = locationField['latitude'] as double?;
      final lng = locationField['longitude'] as double?;
      if (lat != null && lng != null) {
        geoPoint = GeoPoint(lat, lng);
      }
    }

    // final timestampField = data['timestamp'] as Timestamp?;
    // final createdAtField = data['created_at'] as Timestamp?;
    DateTime? parseDate(dynamic field) {
      if (field is Timestamp) return field.toDate();
      if (field is String) return DateTime.tryParse(field);
      if (field is DateTime) return field;
      return null;
    }

    final timestamp = parseDate(data['timestamp']) ?? DateTime.now();
    final createdAt = parseDate(data['created_at']) ?? DateTime.now();

    return Adventure(
      id: id,
      uid: data['owner_id'] as String,
      title: data['title'] as String,
      description: data['description'] as String?,
      // timestamp: timestampField?.toDate() ?? DateTime.now(),
      timestamp: timestamp,
      location:
          geoPoint != null
              ? LatLng(geoPoint.latitude, geoPoint.longitude)
              : null,
      photoUrl: data['photo_url'] as String?,
      createdAt: createdAt,
      // createdAt: createdAtField?.toDate() ?? DateTime.now(),
    );
  }

  /// Converte uma instância de [Adventure] em um mapa de dados
  /// compatível com o formato do Firestore.
  static Map<String, dynamic> toFirestore(Adventure adventure) {
    return {
      'owner_id': adventure.uid,
      'title': adventure.title,
      'description': adventure.description,
      'timestamp': Timestamp.fromDate(adventure.timestamp),
      'location':
          adventure.location != null
              ? GeoPoint(
                adventure.location!.latitude,
                adventure.location!.longitude,
              )
              : null,
      'photo_url': adventure.photoUrl,
      'created_at': Timestamp.fromDate(adventure.createdAt),
    };
  }
}
