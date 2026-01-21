import '../../../core/patterns/i_usecases.dart';
import '../../../core/typesdef/types_defs.dart';

abstract interface class IGetCurrentLocationUseCase
    implements IUseCase<LatLngResult, NoParams> {}

abstract interface class IGetPickedFromGalleryUseCase
    implements IUseCase<PickedImageResult, NoParams> {}

abstract interface class IGetPickedFromCameraUseCase
    implements IUseCase<PickedImageResult, NoParams> {}
