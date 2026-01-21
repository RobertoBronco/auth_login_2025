import '../../../core/failures/failure.dart';
import '../../../core/patterns/result.dart';
import '../../../core/services/location_service.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/typesdef/types_defs.dart';
import '../../data/repositories/i_adventures_repository.dart';
import 'i_adventure_usecases.dart';

/// Implementações concretas dos usecases de aventuras.
/// Cada classe delega para o repositório injetado.

class WatchAdventuresUseCaseImpl implements IWatchAdventuresUseCase {
  final IAdventuresRepository _repository;

  WatchAdventuresUseCaseImpl(this._repository);

  @override
  Stream<AdventuresListResult> call(AdventureUidParams params) {
    return _repository.watchAdventures(uid: params.uid);
  }
}

class CreateAdventureUseCaseImpl implements ICreateAdventureUseCase {
  final IAdventuresRepository _repository;

  CreateAdventureUseCaseImpl(this._repository);

  @override
  Future<AdventureResult> call(AdventureParams params) {
    return _repository.createAdventure(adventure: params.adventure);
  }
}

class UpdateAdventureUseCaseImpl implements IUpdateAdventureUseCase {
  final IAdventuresRepository _repository;

  UpdateAdventureUseCaseImpl(this._repository);

  @override
  Future<VoidResult> call(AdventureParams params) {
    return _repository.updateAdventure(adventure: params.adventure);
  }
}

class DeleteAdventureUseCaseImpl implements IDeleteAdventureUseCase {
  final IAdventuresRepository _repository;

  DeleteAdventureUseCaseImpl(this._repository);

  @override
  Future<VoidResult> call(DeleteAdventureParams params) {
    return _repository.deleteAdventure(uid: params.uid, id: params.id);
  }
}
