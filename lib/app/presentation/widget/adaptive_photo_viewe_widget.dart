import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class AdaptivePhotoView extends StatefulWidget {
  final Uint8List? bytes;
  final String? imageUrl;

  const AdaptivePhotoView({
    super.key,
    this.bytes,
    this.imageUrl,
  });

  @override
  State<AdaptivePhotoView> createState() => _AdaptivePhotoViewState();
}

class _AdaptivePhotoViewState extends State<AdaptivePhotoView> {
  double? _aspectRatio;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateAspectRatio();
    });
  }

  @override
  void didUpdateWidget(covariant AdaptivePhotoView oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.bytes != oldWidget.bytes ||
        widget.imageUrl != oldWidget.imageUrl) {
      _calculateAspectRatio();
    }
  }

  Future<void> _calculateAspectRatio() async {
    try {
      // 1. Se houver bytes
      if (widget.bytes != null) {
        final completer = Completer<ui.Image>();
        ui.decodeImageFromList(widget.bytes!, completer.complete);
        final image = await completer.future;

        if (mounted) {
          setState(() => _aspectRatio = image.width / image.height);
        }
        return;
      }

      // 2. Se houver URL
      final url = widget.imageUrl;
      if (url != null && url.isNotEmpty) {
        final completer = Completer<ui.Image>();

        final networkImage = NetworkImage(url);
        final stream = networkImage.resolve(const ImageConfiguration());

        late final ImageStreamListener listener;

        listener = ImageStreamListener(
          (info, _) => completer.complete(info.image),
          onError: (error, _) => completer.completeError(error),
        );

        stream.addListener(listener);

        try {
          final image = await completer.future;
          if (mounted) {
            setState(() => _aspectRatio = image.width / image.height);
          }
        } finally {
          stream.removeListener(listener);
        }
      }
    } catch (_) {
      // fallback silencioso
    }
  }

  @override
  Widget build(BuildContext context) {
    final aspectRatio = _aspectRatio ?? 16 / 9;

    Widget content;

    if (widget.bytes != null) {
      content = Image.memory(widget.bytes!, fit: BoxFit.cover);
    } else if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      content = Image.network(widget.imageUrl!, fit: BoxFit.cover);
    } else {
      content = const Center(
        child: Icon(Icons.photo, size: 64, color: Colors.white),
      );
    }

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          color: Theme.of(context).colorScheme.primaryContainer,
          child: content,
        ),
      ),
    );
  }
}
