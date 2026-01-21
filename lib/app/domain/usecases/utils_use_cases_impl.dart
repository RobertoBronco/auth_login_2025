import 'i_utils_usecases.dart';
import '../../../core/failures/failure.dart';
import '../../../core/patterns/result.dart';
import '../../../core/services/imager_picker_service.dart';
import '../../../core/services/location_service.dart';
import '../../../core/typesdef/types_defs.dart';
import 'package:geolocator/geolocator.dart';

class GetCurrentLocationUseCaseImpl implements IGetCurrentLocationUseCase {
  GetCurrentLocationUseCaseImpl();

  @override
  Future<LatLngResult> call(NoParams params) async {
    final LocationService locationService = LocationService();
    try {
      final loc = await locationService.getCurrentLatLng();
      if (loc == null) {
        return Error(LocationFailure('Localização retornada é nula.'));
      }
      return Success(loc);
    } catch (e) {
      if (e is PermissionDeniedException) {
        return Error(LocationFailure('Permissão de localização negada.'));
      }
      return Error(LocationFailure('Erro ao obter localização: $e'));
    }
  }
}

class GetGetPickedFromGalleryUseCaseImpl
    implements IGetPickedFromGalleryUseCase {
  GetGetPickedFromGalleryUseCaseImpl();

  @override
  Future<PickedImageResult> call(NoParams params) async {
    try {
      final imagePickerService = ImagePickerService();

      final pickedImage = await imagePickerService.pickFromGallery();
      if (pickedImage == null) {
        return Error(ImagePickFromGalleryFailure());
      }
      return Success(pickedImage);
    } catch (e) {
      return Error(
        ImagePickFromGalleryFailure('Erro ao selecionar imagem: $e'),
      );
    }
  }
}

class GetGetPickedFromCameraUseCaseImpl implements IGetPickedFromCameraUseCase {
  GetGetPickedFromCameraUseCaseImpl();

  @override
  Future<PickedImageResult> call(NoParams params) async {
    try {
      final imagePickerService = ImagePickerService();

      final pickedImage = await imagePickerService.captureWithCamera();
      if (pickedImage == null) {
        return Error(ImageCaptureWithCameraFailure());
      }
      return Success(pickedImage);
    } catch (e) {
      return Error(
        ImageCaptureWithCameraFailure('Erro ao capturar imagem: $e'),
      );
    }
  }
}
