import 'dart:async';

import 'package:latlong2/latlong.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../../core/failures/failure.dart';
import '../../../core/patterns/command.dart';
import '../../../core/services/imager_picker_service.dart';
import '../commands/utils_command.dart';
import 'utils_state_viewmodel.dart';

class UtilsCommandsVM {
  final UtilsStateVM state;
  final GetCurrentLocationCommand _getCurrentLocationCommand;
  final GetPickedFromCameraCommand _getPickedFromCameraCommand;
  final GetPickedFromGalleryCommand _getPickedFromGalleryCommand;

  UtilsCommandsVM({
    required this.state,
    required GetCurrentLocationCommand getCurrentLocationCommand,
    required GetPickedFromCameraCommand getPickedFromCameraCommand,
    required GetPickedFromGalleryCommand getPickedFromGalleryCommand,
  }) : _getCurrentLocationCommand = getCurrentLocationCommand,
       _getPickedFromCameraCommand = getPickedFromCameraCommand,
       _getPickedFromGalleryCommand = getPickedFromGalleryCommand {
    // Observadores que reagem automaticamente ao término dos comandos
    _observeGettingLocation();
    _observePickingImageFromCamera();
    _observePickingImageFromGallery();
  }

  // ========================================================
  //   GETTERS PARA WIDGETS USAREM DIRETAMENTE OS COMANDOS
  // ========================================================
  GetCurrentLocationCommand get getCurrentLocationCommand =>
      _getCurrentLocationCommand;
  GetPickedFromCameraCommand get getPickedFromCameraCommand =>
      _getPickedFromCameraCommand;
  GetPickedFromGalleryCommand get getPickedFromGalleryCommand =>
      _getPickedFromGalleryCommand;

  // ========================================================
  //   MÉTODOS PÚBLICOS (CHAMADOS PELOS WIDGETS)
  //   que disparam os commands
  // ========================================================

  Future<void> getCurrentLocation() async {
    state.clearMessage();
    await _getCurrentLocationCommand.executeWith(()); // dispara o comando
  }

  Future<void> getPickedFromCamera() async {
    state.clearMessage();
    await _getPickedFromCameraCommand.executeWith(()); // dispara o comando
  }

  Future<void> getPickedFromGallery() async {
    state.clearMessage();
    await _getPickedFromGalleryCommand.executeWith(()); // dispara o comando
  }

  // ========================================================
  //   MÉTODO GENÉRICO DE OBSERVAÇÃO DE COMANDOS
  // ========================================================
  void _observeCommand<T>(
    Command<T, Failure> command, {
    required void Function(T data) onSuccess,
    void Function(Failure err)? onFailure,
  }) {
    effect(() {
      // 1) Ignora enquanto está executando
      if (command.isExecuting.value) return;

      // 2) Ignora até existir um resultado
      final result = command.result.value;
      if (result == null) return;

      // 3) Sucesso ou falha
      result.fold(
        onSuccess: (data) {
          state.clearMessage(); // sempre limpa erros em sucesso
          onSuccess(data); // ação específica para esse comando
        },
        onFailure: (err) {
          state.setMessage(err.msg); // registra o erro no estado
          if (onFailure != null) onFailure(err);
        },
      );
    });
  }

  // ========================================================
  //   OBSERVERS ESPECÍFICOS
  // ========================================================
  void _observeGettingLocation() {
    _observeCommand<LatLng>(
      _getCurrentLocationCommand,
      onSuccess: (location) {
        state.currentLocation.value = location;
      },
      onFailure: (err) {
        state.setMessage(err.msg);
      },
    );
  }

  void _observePickingImageFromCamera() {
    _observeCommand<PickedImage>(
      _getPickedFromCameraCommand,
      onSuccess: (pickedImage) {
        state.pickedImage.value = pickedImage;
      },
      onFailure: (err) {
        state.setMessage(err.msg);
      },
    );
  }

  void _observePickingImageFromGallery() {
    _observeCommand<PickedImage>(
      _getPickedFromGalleryCommand,
      onSuccess: (pickedImage) {
        state.pickedImage.value = pickedImage;
      },
      onFailure: (err) {
        state.setMessage(err.msg);
      },
    );
  }
}
