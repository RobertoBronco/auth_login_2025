import 'package:signals_flutter/signals_flutter.dart';

import '../../domain/facades/i_utils_use_case_facade.dart';
import '../commands/utils_command.dart';
import 'utils_commands_viewmodel.dart';
import 'utils_state_viewmodel.dart';

/// ViewModel responsável por gerenciar o estado de
/// funcioalidades utilitárias cmo imagens e localização
class UtilsVM {
  /// dispara os commands e effects
  late final UtilsCommandsVM _commands;

  /// estados de utils (imagem, localização, etc)
  late final UtilsStateVM _state;

  /// Signal de loading para indicar operações em andamento
  late final Signal<bool> _loading;

  /// Getter público para acessar o estado da viewmodel
  UtilsStateVM get state => _state;

  /// Getter público para acessar os comandos da viewmodel
  UtilsCommandsVM get commands => _commands;

  /// Getter público para acessar o signal de loading
  ReadonlySignal<bool> get loading => _loading.readonly();

  UtilsVM({required IUtilsUseCaseFacade facade}) {
    /// estado
    _state = UtilsStateVM();

    // dispara os commands e effects
    _commands = UtilsCommandsVM(
      // session: _session,
      state: _state,
      getCurrentLocationCommand: GetCurrentLocationCommand(facade),
      getPickedFromCameraCommand: GetPickedFromCameraCommand(facade),
      getPickedFromGalleryCommand: GetPickedFromGalleryCommand(facade),
    );

    /// signal de loading
    _loading = signal(false);
  }

  // --- Comandos expostos ---
  GetCurrentLocationCommand get getCurrentLocationCommand =>
      _commands.getCurrentLocationCommand;
  GetPickedFromCameraCommand get getPickedFromCameraCommand =>
      _commands.getPickedFromCameraCommand;
  GetPickedFromGalleryCommand get getPickedFromGalleryCommand =>
      _commands.getPickedFromGalleryCommand;

  // void dispose() {
  //   _commands.dispose();
  // }
}
