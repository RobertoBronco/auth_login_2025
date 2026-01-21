import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart' as ip;

/// Representa o resultado da seleção de uma imagem.
///
/// Contém os bytes da imagem, o nome do arquivo (quando disponível)
/// e o tipo MIME (por exemplo: 'image/jpeg').
class PickedImage {
  final Uint8List bytes;
  final String? fileName;
  final String? mimeType;

  PickedImage({required this.bytes, this.fileName, this.mimeType});
}

/// Serviço responsável por selecionar ou capturar imagens,
/// com suporte multiplataforma (Android, iOS e Web).
class ImagePickerService {
  /// Seleciona uma imagem da galeria (ou do sistema de arquivos no caso da Web).
  ///
  /// Utiliza o [FilePicker] para garantir um comportamento consistente
  /// entre plataformas, evitando dependência de `dart:io`.
  ///
  /// Retorna uma instância de [PickedImage] se a seleção for bem-sucedida,
  /// ou `null` caso o usuário cancele ou ocorra algum erro.
  Future<PickedImage?> pickFromGallery() async {
    // Abre o seletor de arquivos limitando a imagens
    final res = await FilePicker.platform.pickFiles(
      type: FileType.image,
      withData: true, // Garante que os bytes do arquivo sejam carregados
    );

    // Caso o usuário cancele ou não selecione nada
    if (res == null || res.files.isEmpty) return null;

    final f = res.files.first;

    // Verifica se os bytes da imagem estão disponíveis
    if (f.bytes == null) return null;

    // Retorna o resultado encapsulado na classe PickedImage
    return PickedImage(
      bytes: f.bytes!,
      fileName: f.name,
      mimeType: null, // O tipo MIME pode ser identificado posteriormente, se necessário
    );
  }

  /// Captura uma imagem utilizando a câmera do dispositivo.
  ///
  /// Em plataformas móveis (Android/iOS), utiliza o pacote [image_picker].
  /// No caso da Web, a captura direta por câmera não é garantida, então
  /// o método faz um *fallback* para a seleção via galeria.
  ///
  /// Retorna uma instância de [PickedImage] se a captura for bem-sucedida,
  /// ou `null` caso o usuário cancele ou ocorra algum erro.
  Future<PickedImage?> captureWithCamera() async {
    // Em plataformas Web, a captura direta por câmera é limitada,
    // então o método redireciona para a seleção da galeria.
    if (kIsWeb) {
      return pickFromGallery();
    }

    // Inicializa o seletor de imagem nativo
    final picker = ip.ImagePicker();

    // Tenta capturar a imagem pela câmera com ajustes de qualidade e tamanho
    final x = await picker.pickImage(
      source: ip.ImageSource.camera,
      maxWidth: 2400,
      maxHeight: 2400,
      imageQuality: 85,
    );

    // Retorna null caso o usuário cancele
    if (x == null) return null;

    // Lê os bytes da imagem capturada
    final bytes = await x.readAsBytes();

    // Retorna o resultado padronizado
    return PickedImage(
      bytes: bytes,
      fileName: x.name,
      mimeType: 'image/jpeg',
    );
  }
}
