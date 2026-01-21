import 'dart:typed_data';

import 'package:latlong2/latlong.dart' show LatLng;

/// Domain entity representing an Adventure (user activity).
class Adventure {
  final String id;
  final String uid;
  final String title;
  final String? description;
  final DateTime timestamp;
  final LatLng? location;
  final String? photoUrl;
  final Uint8List? photoBytes;
  final DateTime createdAt;

  const Adventure({
    required this.id,
    required this.uid,
    required this.title,
    required this.timestamp,
    required this.createdAt,
    this.description,
    this.location,
    this.photoUrl,
    this.photoBytes,
  });

  Adventure copyWith({
    String? id,
    String? uid,
    String? title,
    String? description,
    DateTime? timestamp,
    LatLng? location,
    String? photoUrl,
    Uint8List? photoBytes,
    DateTime? createdAt,
  }) {
    return Adventure(
      id: id ?? this.id,
      uid: uid ?? this.uid,
      title: title ?? this.title,
      description: description ?? this.description,
      timestamp: timestamp ?? this.timestamp,
      location: location ?? this.location,
      photoUrl: photoUrl ?? this.photoUrl,
      photoBytes: photoBytes ?? this.photoBytes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
