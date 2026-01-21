
import '../../../core/patterns/i_usecases.dart';
import '../../../core/typesdef/types_defs.dart';

/// Use cases para operações com "adventures".

abstract interface class IWatchAdventuresUseCase
    implements IStreamUseCase<AdventuresListResult, AdventureUidParams> {}

abstract interface class ICreateAdventureUseCase
    implements IUseCase<AdventureResult, AdventureParams> {}

abstract interface class IUpdateAdventureUseCase
    implements IUseCase<VoidResult, AdventureParams> {}

abstract interface class IDeleteAdventureUseCase
    implements IUseCase<VoidResult, DeleteAdventureParams> {}

