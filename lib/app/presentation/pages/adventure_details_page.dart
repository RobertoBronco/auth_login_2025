import 'package:auth_login/app/domain/models/adventure_entity.dart';
import 'package:auth_login/app/presentation/widget/adaptive_photo_viewe_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class AdventureDetailsPage extends StatelessWidget {
  final Adventure adventure;
  const AdventureDetailsPage({super.key, required this.adventure});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AdaptivePhotoView(
              bytes: adventure.photoBytes,
              imageUrl: adventure.photoUrl,
            ),
            // ClipRRect(
            //   borderRadius: BorderRadius.circular(16),
            //   child: AspectRatio(
            //     aspectRatio: 16 / 9,
            //     child: adventure.photoBytes == null
            //         ? Container(
            //             color: Theme.of(context).colorScheme.primaryContainer,
            //             child: const Center(child: Icon(Icons.photo, size: 64, color: Colors.white)),
            //           )
            //         : Image.memory(adventure.photoBytes!, fit: BoxFit.cover),
            //   ),
            // ),
            const SizedBox(height: 16),
            Text(
              adventure.title,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            if (adventure.description != null &&
                adventure.description!.isNotEmpty)
              Text(
                adventure.description!,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.access_time),
                const SizedBox(width: 8),
                Text(_formatDate(adventure.timestamp)),
              ],
            ),
            const SizedBox(height: 16),
            if (adventure.location != null)
              _MapCard(center: adventure.location!),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime d) {
    return '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} ${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }
}

class _MapCard extends StatelessWidget {
  final LatLng center;
  const _MapCard({required this.center});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 220,
        child: FlutterMap(
          options: MapOptions(initialCenter: center, initialZoom: 13),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'diariia_aventura',
            ),
            MarkerLayer(
              markers: [
                Marker(
                  point: center,
                  width: 36,
                  height: 36,
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.red,
                    size: 36,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
