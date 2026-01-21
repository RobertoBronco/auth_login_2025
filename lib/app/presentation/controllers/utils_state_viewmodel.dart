import 'package:latlong2/latlong.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../../core/services/imager_picker_service.dart';



/// Estado reativo da viewmodel de utilitários
class UtilsStateVM {
  /// Localização atual do dispositivo
  final currentLocation = signal<LatLng?>(null);

  /// Imagem selecionada ou capturada
  final pickedImage = signal<PickedImage?>(null);

  /// Mensagem de erro ou aviso, inicializada como nula
  final message = signal<String?>(null);

  // ----------------------------------------------------------
  // Computed properties
  // ----------------------------------------------------------
  
  // ----------------------------------------------------------
  // Métodos auxiliares 
  // ----------------------------------------------------------
  /// Limpa qualquer mensagem de erro ou aviso
  void clearMessage() => message.value = null;

  /// Define uma mensagem de erro ou aviso
  void setMessage(String msg) => message.value = msg;

  /// Restaura todos os estados para seus valores iniciais
  void reset() {
    currentLocation.value = null;
    pickedImage.value = null;
    message.value = null;
  }
}
