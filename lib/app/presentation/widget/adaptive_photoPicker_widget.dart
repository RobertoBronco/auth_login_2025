import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

/// Widget responsável por exibir uma imagem adaptando automaticamente
/// sua proporção (aspect ratio) ao tamanho real da foto.
///
/// Também fornece dois botões para o usuário escolher entre:
/// - Selecionar uma imagem da galeria
/// - Capturar uma nova imagem pela câmera
class AdaptivePhotoPicker extends StatefulWidget {
  /// Bytes da imagem carregada (vindo da galeria ou câmera)
  final Uint8List? bytes;

  /// Endereço Url da Imagem
  final String? imageUrl;

  /// Callback chamado quando o usuário deseja escolher uma imagem da galeria
  final VoidCallback onPick;

  /// Callback chamado quando o usuário deseja tirar uma foto
  final VoidCallback onCapture;

  const AdaptivePhotoPicker({
    super.key,
    this.bytes,
    this.imageUrl,
    required this.onPick,
    required this.onCapture,
  });

  @override
  State<AdaptivePhotoPicker> createState() => _AdaptivePhotoPickerState();
}

class _AdaptivePhotoPickerState extends State<AdaptivePhotoPicker> {
  /// Guardará a proporção da imagem (largura / altura)
  /// Exemplo: 1.33 = 4:3, 1.78 = 16:9, etc.
  double? _aspectRatio;

  @override
  void initState() {
    super.initState();

    // Aguarda o primeiro frame para garantir que a URL ou bytes já estejam prontos
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _calculateAspectRatio();
    });
  }

  @override
  void didUpdateWidget(covariant AdaptivePhotoPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Se bytes mudaram, recalcula proporção
    if (widget.bytes != oldWidget.bytes) {
      _calculateAspectRatio();
    }
  }

  /// Calcula a proporção (aspect ratio) da imagem carregada.
  /// Usa `ui.decodeImageFromList` para bytes locais e `ImageStream` para imagens remotas.
  Future<void> _calculateAspectRatio() async {
    try {
      //  Se há bytes locais (imagem da câmera ou galeria)
      if (widget.bytes != null) {
        // Cria um objeto para esperar o resultado da decodificação
        final completer = Completer<ui.Image>();
        // Converte os bytes em uma imagem real
        ui.decodeImageFromList(widget.bytes!, completer.complete);
        // Espera a imagem ser carregada
        final image = await completer.future;

        if (mounted) {
          setState(() => _aspectRatio = image.width / image.height);
        }
        return;
      }

      // Se há URL da imagem (modo edição)
      final url = widget.imageUrl;
      if (url != null && url.isNotEmpty) {
        // Cria um objeto para esperar o carregamento da imagem
        final completer = Completer<ui.Image>();

        // Cria uma imagem de rede a partir da URL
        final networkImage = NetworkImage(url);

        // Inicia o carregamento da imagem
        final stream = networkImage.resolve(const ImageConfiguration());

        // Listener para saber quando a imagem terminou de carregar
        late final ImageStreamListener listener;

        listener = ImageStreamListener(
          // Quando a imagem é carregada com sucesso
          (info, _) {
            completer.complete(info.image);
          },
          // Quando ocorre algum erro
          onError: (error, _) {
            completer.completeError(error);
          },
        );

        // Adiciona o listener ao stream de imagem
        stream.addListener(listener);

        try {
          // Espera o carregamento da imagem terminar
          final image = await completer.future;

          // Atualiza o aspect ratio quando a imagem estiver disponível
          if (mounted) {
            setState(() => _aspectRatio = image.width / image.height);
          }
        } finally {
          // Remove o listener para evitar vazamento de memória
          stream.removeListener(listener);
        }
      }
    } catch (_) {
      // Ignora erros de carregamento
    }
  }

  @override
  Widget build(BuildContext context) {
    // Se ainda não foi possível calcular a proporção real da imagem,
    // usa 16:9 como valor padrão.
    final aspectRatio = _aspectRatio ?? 16 / 9;

    // Escolhe o conteúdo a ser exibido (bytes, imageUrl ou ícone padrão)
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// Área da imagem com bordas arredondadas
        AspectRatio(
          aspectRatio: aspectRatio,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              // Se ainda não há imagem, exibe ícone genérico.
              child: content,
            ),
          ),
        ),
        const SizedBox(height: 8),

        /// Botões de ação: Galeria e Câmera
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: widget.onPick,
                icon: const Icon(Icons.photo_library),
                label: const Text('Galeria'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: widget.onCapture,
                icon: const Icon(Icons.photo_camera),
                label: const Text('Câmera'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
