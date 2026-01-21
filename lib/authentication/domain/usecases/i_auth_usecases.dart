import '../../../core/patterns/i_usecases.dart';
import '../../../core/typesdef/types_defs.dart';

abstract interface class ISignInUseCase
    implements IUseCase<AuthSessionResult, SignInParams> {}

abstract interface class ISignInWithGoogleUseCase
    implements IUseCase<AuthSessionResult, NoParams> {}

abstract interface class ISignOutUseCase
    implements IUseCase<VoidResult, NoParams> {}

abstract interface class ISignUpUseCase
    implements IUseCase<AuthSessionResult, SignUpParams> {}
// abstract interface class IAddCurrencyUseCase
//     implements IUseCase<VoidResult,CurrencyParams> {}
// abstract interface class IRemoveCurrencyUseCase
//     implements IUseCase<VoidResult,CodeCurrencyParams> {}
// abstract interface class IUpdateCurrencyUseCase 
//     implements IUseCase<VoidResult,CurrencyParams> {}
// abstract interface class IGetAllCurrenciesUseCase
//     implements IUseCase<CurrencyListResult,NoParams> {}
// abstract interface class IGetFavoriteCurrenciesUseCase
//     implements IUseCase<CurrencyListResult,NoParams> {}
// abstract interface class IGetHistoricalQuotesUseCase
//     implements IUseCase<HistoricalQuotesResult,CodeCurrencyParams> {}    
// abstract interface class IGetCurrencyUseCase
//     implements IUseCase<CurrencyResult,CodeCurrencyParams> {}
