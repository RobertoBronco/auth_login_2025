import '../../app/data/repositories/adventures_repositoty_impl.dart';
import '../../app/data/repositories/i_adventures_repository.dart';
import '../../app/data/services/firebase_adventures_service_impl.dart';
import '../../app/data/services/i_adventures_service.dart';
import '../../app/domain/facades/adventure_use_case_facade_impl.dart';
import '../../app/domain/facades/i_adventure_use_case_facade.dart';
import '../../app/domain/facades/i_utils_use_case_facade.dart';
import '../../app/domain/facades/utils_use_case_facase_impl.dart';
import '../../app/domain/usecases/adventure_use_cases_impl.dart';
import '../../app/domain/usecases/i_adventure_usecases.dart';
import '../../app/domain/usecases/i_utils_usecases.dart';
import '../../app/domain/usecases/utils_use_cases_impl.dart';
import '../../app/presentation/controllers/adventure_form_viewmodel.dart';
import '../../app/presentation/controllers/adventure_list_viewmodel.dart';
import '../../app/presentation/controllers/utils_viewmodel.dart';
import 'package:auto_injector/auto_injector.dart';

import '../../authentication/data/repositories/auth_repository_impl.dart';
import '../../authentication/data/repositories/i_auth_repository.dart';
import '../../authentication/data/services/local/auth_local_session_manager.dart';
import '../../authentication/data/services/local/i_local_session_store.dart';
import '../../authentication/data/services/local/shared_pref_local_session_service.dart';
import '../../authentication/data/services/remote/firebase_auth_service.dart';
import '../../authentication/data/services/remote/i_auth_service.dart';
import '../../authentication/domain/facades/auth_use_case_facade_impl.dart';
import '../../authentication/domain/facades/i_auth_use_case_facade.dart';
import '../../authentication/domain/usecases/auth_usecases_impl.dart';
import '../../authentication/domain/usecases/i_auth_usecases.dart';
import '../../authentication/presentation/controllers/auth_session_viewmodel.dart';
import '../theme/theme_controller.dart';

final injector = AutoInjector();
void setupDependencyInjection() {
  injector.addSingleton<ThemeController>(ThemeController.new);

  // modulo de autenticação
  injector.addSingleton<ILocalSessionStore>(SharedPrefLocalSessionService.new);
  injector.addSingleton<AuthLocalSessionManager>(AuthLocalSessionManager.new);
  injector.addSingleton<IAuthService>(FirebaseAuthService.new);
  injector.addSingleton<IAuthRepository>(AuthRepositoryImpl.new);

  // use cases
  injector.addSingleton<ISignUpUseCase>(SignUpUseCase.new);
  injector.addSingleton<ISignInUseCase>(SignInUseCase.new);
  injector.addSingleton<ISignInWithGoogleUseCase>(SignInWithGoogleUseCase.new);
  injector.addSingleton<ISignOutUseCase>(SignOutUseCase.new);
  injector.addSingleton<IAuthUseCaseFacade>(AuthUseCaseFacadeImpl.new);

  // viewmodels (gerais)
  injector.addSingleton<AuthViewModel>(AuthViewModel.new);
  injector.addSingleton<UtilsVM>(UtilsVM.new);

  // modulo dedicado a aventuras pode ser registrado aqui
  injector.addSingleton<IAdventuresService>(FirebaseAdventuresService.new);
  injector.addSingleton<IAdventuresRepository>(AdventuresRepositoryImpl.new);

  //use cases de aventuras podem ser registrados aqui
  injector.addLazySingleton<IWatchAdventuresUseCase>(WatchAdventuresUseCaseImpl.new);
  injector.addLazySingleton<ICreateAdventureUseCase>(CreateAdventureUseCaseImpl.new);
  injector.addLazySingleton<IUpdateAdventureUseCase>(UpdateAdventureUseCaseImpl.new);
  injector.addLazySingleton<IDeleteAdventureUseCase>(DeleteAdventureUseCaseImpl.new);
  injector.addLazySingleton<IAdventureUseCaseFacade>(AdventureUseCaseFacadeImpl.new);
  
  // use cases utilitários podem ser registrados aqui
  injector.addLazySingleton<IGetCurrentLocationUseCase>(GetCurrentLocationUseCaseImpl.new);
  injector.addLazySingleton<IGetPickedFromGalleryUseCase>(GetGetPickedFromGalleryUseCaseImpl.new);
  injector.addLazySingleton<IGetPickedFromCameraUseCase>(GetGetPickedFromCameraUseCaseImpl.new);
  injector.addLazySingleton<IUtilsUseCaseFacade>(UtilsUseCaseFacade.new);

  // viewmodels (de views) de aventuras podem ser registrados aqui
  injector.addSingleton<AdventureListVM>(AdventureListVM.new);
  injector.addSingleton<AdventureFormVM>(AdventureFormVM.new);

  injector.commit();
}
