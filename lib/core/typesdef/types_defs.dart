import 'package:flutter/foundation.dart';
import 'package:latlong2/latlong.dart';

import '../../app/domain/models/adventure_entity.dart';
import '../../authentication/domain/models/auth_entities.dart';
import '../failures/failure.dart';
import '../patterns/result.dart';
import '../services/imager_picker_service.dart';

// typedefs para tipo Result
typedef VoidResult = Result<void, Failure>;
typedef AuthSessionResult = Result<AuthSession, Failure>;
typedef AdventureResult = Result<Adventure,Failure>;
typedef AdventuresListResult = Result<List<Adventure>,Failure>;
typedef LatLngResult = Result<LatLng,Failure>;
typedef PickedImageResult = Result<PickedImage,Failure>;

// typedef HistoricalQuotesResult = Result<List<HistoricalQuote>,Failure>;
//typedef CompleteWeatherResult = Result<(Weather, List<WeatherForecast>),Failure>;

// typedfs para parâmetros
//typedef CoordinatesParams = ({@required double lat, @required double lon});
/// tipos usadoos para modulo de autenticação
typedef NoParams = ();
typedef SignInParams = ({@required String email, @required String password});
typedef SignUpParams =
    ({String? name, @required String email, @required String password});

/// tipos usados para modulo de aventuras
typedef AdventureUidParams = ({@required String uid});
typedef AdventureParams = ({@required Adventure adventure});
typedef DeleteAdventureParams = ({@required String uid, @required String id});
