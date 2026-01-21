import 'i_utils_use_case_facade.dart';
import '../usecases/i_utils_usecases.dart';
import '../../../core/typesdef/types_defs.dart';

class UtilsUseCaseFacade implements IUtilsUseCaseFacade {
  final IGetCurrentLocationUseCase _getCurrentLocationUseCase;
  final IGetPickedFromGalleryUseCase _getPickedFromGalleryUseCase;
  final IGetPickedFromCameraUseCase _getPickedFromCameraUseCase;
  UtilsUseCaseFacade(
    {required IGetCurrentLocationUseCase getCurrentLocationUseCase,
    required IGetPickedFromGalleryUseCase getPickedFromGalleryUseCase, 
    required IGetPickedFromCameraUseCase getPickedFromCameraUseCase})
      : _getCurrentLocationUseCase = getCurrentLocationUseCase,
        _getPickedFromGalleryUseCase = getPickedFromGalleryUseCase,
        _getPickedFromCameraUseCase = getPickedFromCameraUseCase;

  @override
  Future<LatLngResult> getCurrentLocation(NoParams params) {
    return _getCurrentLocationUseCase(params);
  }

  @override
  Future<PickedImageResult> getPickedFromCamera(NoParams params) {
    return _getPickedFromCameraUseCase(params);
  }

  @override
  Future<PickedImageResult> getPickedFromGallery(NoParams params) {
    return _getPickedFromGalleryUseCase(params);
  } 
  
}
