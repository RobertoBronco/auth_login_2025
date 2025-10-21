import '../failures/failure.dart';
import '../patterns/result.dart';
import '../../domain/models/auth_entities.dart';
import 'package:flutter/foundation.dart';

// typedefs para tipo Result
typedef VoidResult = Result<void, Failure>;
typedef AuthSessionResult = Result<AuthSession, Failure>;
// typedef CurrencyListResult = Result<List<Currency>,Failure>;
// typedef HistoricalQuotesResult = Result<List<HistoricalQuote>,Failure>;
//typedef CompleteWeatherResult = Result<(Weather, List<WeatherForecast>),Failure>;

// typedfs para parâmetros
//typedef CoordinatesParams = ({@required double lat, @required double lon});
typedef NoParams = ();
typedef SignInParams = ({@required String email, @required String password});
typedef SignUpParams =
    ({String? name, @required String email, @required String password});
// typedef CodeCurrencyParams = ({@required String code});
