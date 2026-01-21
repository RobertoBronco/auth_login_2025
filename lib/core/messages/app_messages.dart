class AppMessages {
  static const error = _Error();
}

class _Error {
  const _Error();
  final String defaultError = 'Ocorreu um erro inesperado.';
  final String serverError = 'Falha ao conectar com o servidor.';
  final String cacheError = 'Falha ao carregar dados locais.';
  final String apiError = 'Falha na comunicação com a API.';
  final String apiSaveError = 'Falha ao salvar dados na API.';
  final String apiException = 'Exceção na API.';
  final String databaseError = 'Falha ao operar o banco de dados.';
  final String databaseInsertError =
      'Falha ao inserir dados no banco de dados.';
  final String databaseQueryError =
      'Falha ao consultar dados no banco de dados.';
  final String databaseUpdateError =
      'Falha ao atualizar dados no banco de dados.';
  final String databaseDeleteError =
      'Falha ao deletar dados no banco de dados.';
  final String invalidInput =
      'Entrada inválida. Verifique os dados fornecidos.';
  // ==== Erros específicos de Adventure ====
  final String adventureStreamError = 'Falha ao carregar a lista de aventuras.';
  final String adventureCreateError = 'Falha ao criar a aventura.';
  final String adventureUpdateError = 'Falha ao atualizar a aventura.';
  final String adventureDeleteError = 'Falha ao excluir a aventura.';
  final String adventureNotFound = 'A aventura solicitada não foi encontrada.';
  final String adventurePermissionError =
      'Permissão negada. Você não é o proprietário desta aventura.';
  final String adventureValidationError =
      'Os dados da aventura são inválidos ou incompletos.';
  final String adventureImageError =
      'Falha ao carregar ou salvar as mídias da aventura.';
  final String adventureNetworkError =
      'Não foi possível sincronizar a aventura com o servidor.';
  final String locationError = 'Não foi possível obter a localização atual.';
  final String imagePickErrorFromGallery =
      'Falha ao selecionar a imagem da galeria.';
  final String imageCaptureErrorWithCamera =
      'Falha ao capturar a imagem com a câmera.';
}
