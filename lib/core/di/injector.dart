import 'package:auth_login/data/repositories/auth_repository_impl.dart';
import 'package:auth_login/data/repositories/i_auth_repository.dart';
import 'package:auth_login/data/services/local/auth_local_session_manager.dart';
import 'package:auth_login/data/services/local/i_local_session_store.dart';
import 'package:auth_login/data/services/local/shared_pref_local_session_service.dart';
import 'package:auth_login/data/services/remote/firebase_auth_service.dart';
import 'package:auth_login/data/services/remote/i_auth_service.dart';
import 'package:auth_login/domain/facades/auth_use_case_facade_impl.dart';
import 'package:auth_login/domain/facades/i_auth_use_case_facade.dart';
import 'package:auth_login/domain/usecases/auth_usecases_impl.dart';
import 'package:auth_login/domain/usecases/i_auth_usecases.dart';
import 'package:auth_login/presentation/controllers/auth_session_viewmodel.dart';

import '../theme/theme_controller.dart';
import 'package:auto_injector/auto_injector.dart';

final injector = AutoInjector();
void setupDependencyInjection() {
  injector.addSingleton<ThemeController>(ThemeController.new);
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

  // viewmodels 
  injector.addSingleton<AuthViewModel>(AuthViewModel.new);



  injector.commit();
}
