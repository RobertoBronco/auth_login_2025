import '../../../core/typesdef/types_defs.dart';

abstract interface class IUtilsUseCaseFacade {
  Future<LatLngResult> getCurrentLocation(NoParams params);

  Future<PickedImageResult> getPickedFromGallery(NoParams params);

  Future<PickedImageResult> getPickedFromCamera(NoParams params);
}