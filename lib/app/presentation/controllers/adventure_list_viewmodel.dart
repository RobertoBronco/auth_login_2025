import '../../domain/facades/i_adventure_use_case_facade.dart';
import '../commands/adventure_commands.dart';
import 'adventure_list_commands_viewmodel.dart';
import 'adventure_list_state_viewmodel.dart';
import '../../../authentication/presentation/controllers/auth_session_viewmodel.dart';
import 'package:signals_flutter/signals_flutter.dart';


/// ViewModel responsável por gerenciar o estado da lista de aventuras
class AdventureListVM {
  /// Sessao de autenticação atual
  final AuthViewModel _session;

  /// estado da lista de aventuras
  late final AdventuresListStateVM _state;

  /// dispara os commands e effects
  late final AdventureListCommandsVM _commands;

  /// Signal de loading para indicar operações em andamento
  late final Signal<bool> _loading;

  /// Getter público para acessar o estado da viewmodel
  AdventuresListStateVM get state => _state;

  /// Getter público para acessar os comandos da viewmodel
  AdventureListCommandsVM get commands => _commands;

  /// Getter público para acessar o signal de loading
  ReadonlySignal<bool> get loading => _loading.readonly();

  /// Construtor que recebe o repositório de autenticação
  /// Inicializa os signals e cria um efeito reativo para atualizar a sessão
  AdventureListVM({
    required IAdventureUseCaseFacade facade,
    required AuthViewModel session,
  }) : _session = session {
    /// estado da lista de aventuras
    _state = AdventuresListStateVM();

    // dispara os commands e effects
    _commands = AdventureListCommandsVM(
      session: _session,
      state: _state,
      createAdventureCommand: CreateAdventureCommand(facade),
      updateAdventureCommand: UpdateAdventureCommand(facade),
      deleteAdventureCommand: DeleteAdventureCommand(facade),
      watchAdventuresCommand: WatchAdventuresCommand(facade),
    );

    // Signal para indicar operações em andamento (login, registro, logout)
    _loading = signal(false);
  }

  // --- Comandos expostos ---
  CreateAdventureCommand get createAdventureCommand =>
      _commands.createAdventureCommand;
  UpdateAdventureCommand get updateAdventureCommand =>
      _commands.updateAdventureCommand;
  DeleteAdventureCommand get deleteAdventureCommand =>
      _commands.deleteAdventureCommand;
  WatchAdventuresCommand get watchAdventuresCommand =>
      _commands.watchAdventuresCommand;

  void dispose() {
    _commands.dispose();
  }
}
