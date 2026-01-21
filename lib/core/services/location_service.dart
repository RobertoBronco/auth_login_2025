import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

/// Serviço responsável por obter a localização atual do usuário.
///
/// Esta classe atua como um *wrapper* (camada de abstração leve)
/// em torno do pacote [geolocator], para facilitar:
/// - a solicitação de permissões de localização;
/// - e a obtenção das coordenadas atuais (latitude e longitude).
class LocationService {
  /// Retorna a localização atual do usuário como um objeto [LatLng].
  ///
  /// Caso as permissões sejam negadas ou ocorra algum erro durante
  /// a obtenção da posição, retorna `null`.
  Future<LatLng?> getCurrentLatLng() async {
    // Verifica se o app já possui permissão de acesso à localização
    LocationPermission permission = await Geolocator.checkPermission();

    // Caso ainda não tenha, solicita a permissão ao usuário
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // Se o usuário negar permanentemente ou continuar negando, retorna null
    if (permission == LocationPermission.deniedForever ||
        permission == LocationPermission.denied) {
      return null;
    }

    try {
      // Obtém a posição atual do dispositivo com alta precisão
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
        // desiredAccuracy: LocationAccuracy.high,
      );

      // Retorna as coordenadas no formato LatLng (usado em mapas)
      return LatLng(pos.latitude, pos.longitude);
    } catch (_) {
      // Em caso de falha (erro interno, timeout, etc.), retorna null
      return null;
    }
  }
}
