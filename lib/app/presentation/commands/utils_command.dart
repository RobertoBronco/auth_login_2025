import '../../domain/facades/i_utils_use_case_facade.dart';
import '../../../core/failures/failure.dart';
import '../../../core/patterns/command.dart';
import '../../../core/services/imager_picker_service.dart';
import '../../../core/typesdef/types_defs.dart';
import 'package:latlong2/latlong.dart';

final class GetCurrentLocationCommand
    extends ParameterizedCommand<LatLng, Failure, NoParams> {
  final IUtilsUseCaseFacade _utilsUseCaseFacade;

  GetCurrentLocationCommand(this._utilsUseCaseFacade);

  @override
  Future<LatLngResult> execute() async {
    return await _utilsUseCaseFacade.getCurrentLocation(());
  }
}

final class GetPickedFromGalleryCommand
    extends ParameterizedCommand<PickedImage, Failure, NoParams> {
  final IUtilsUseCaseFacade _utilsUseCaseFacade;

  GetPickedFromGalleryCommand(this._utilsUseCaseFacade);

  @override
  Future<PickedImageResult> execute() async {
    return await _utilsUseCaseFacade.getPickedFromGallery(());
  }
}

final class GetPickedFromCameraCommand
    extends ParameterizedCommand<PickedImage, Failure, NoParams> {
  final IUtilsUseCaseFacade _utilsUseCaseFacade;

  GetPickedFromCameraCommand(this._utilsUseCaseFacade);

  @override
  Future<PickedImageResult> execute() async {
    return await _utilsUseCaseFacade.getPickedFromCamera(());
  }
}