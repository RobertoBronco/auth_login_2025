import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:auth_login/app/presentation/widget/adaptive_photoPicker_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:latlong2/latlong.dart';
import 'package:signals_flutter/signals_flutter.dart';

import '../../../authentication/presentation/controllers/auth_session_viewmodel.dart';
import '../../../core/di/injector.dart';
import '../../../router/app_router.dart';
import '../../domain/models/adventure_entity.dart';
import '../controllers/adventure_form_viewmodel.dart';
import '../controllers/utils_viewmodel.dart';

class AdventureFormPage extends StatefulWidget {
  final Adventure? existing;
  const AdventureFormPage({super.key, this.existing});

  @override
  State<AdventureFormPage> createState() => _AdventureFormPageState();
}

class _AdventureFormPageState extends State<AdventureFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final AdventureFormVM _vmc;
  late final UtilsVM _utilsVM;

  DateTime _dateTime = DateTime.now();
  Uint8List? _photoBytes;
  LatLng? _location;
  // bool _loadingLoc = false;

  @override
  void initState() {
    super.initState();
    _vmc = injector.get<AdventureFormVM>();
    _utilsVM = injector.get<UtilsVM>();
    _utilsVM.state.reset();
    _titleCtrl = TextEditingController(text: widget.existing?.title ?? '');
    _descCtrl = TextEditingController(text: widget.existing?.description ?? '');
    _dateTime = widget.existing?.timestamp ?? DateTime.now();
    _photoBytes = widget.existing?.photoBytes;
    _location = widget.existing?.location;
  }

  void _showSnack({required String message, required bool isError}) {
    final color = isError ? Colors.redAccent : Colors.green;
    final icon = isError ? Icons.error_outline : Icons.check_circle_outline;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _pickImage() async {
    await _utilsVM.commands.getPickedFromGallery();

    if (_utilsVM.state.message.value != null) {
      if (mounted) {
        _showSnack(message: _utilsVM.state.message.value!, isError: true);
      }
      return;
    }

    _photoBytes = _utilsVM.state.pickedImage.value?.bytes;
  }

  Future<void> _captureImage() async {
    await _utilsVM.commands.getPickedFromCamera();
    if (_utilsVM.state.message.value != null) {
      if (mounted) {
        _showSnack(message: _utilsVM.state.message.value!, isError: true);
      }
      return;
    }

    _photoBytes = _utilsVM.state.pickedImage.value?.bytes;

    // final picker = ImagePickerService();
    // final result = await picker.captureWithCamera();
    // if (result != null) {
    //   setState(() => _photoBytes = result.bytes);
    // }
  }

  Future<void> _getLocation() async {
    await _utilsVM.commands.getCurrentLocation();

    if (_utilsVM.state.message.value != null) {
      if (mounted) {
        _showSnack(message: _utilsVM.state.message.value!, isError: true);
      }
      return;
    }
    _location = _utilsVM.state.currentLocation.value;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = injector.get<AuthViewModel>();
    if (!auth.session.isAuthenticated) {
      if (mounted) context.goNamed(AppRouteNames.authLogin);
      return;
    }

    final uid = auth.session.session.value?.user.id ?? 'unknown_user';

    final base = Adventure(
      id: widget.existing?.id ?? 'temp',
      uid: uid,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
      timestamp: _dateTime,
      location: _location,
      photoUrl: null,
      photoBytes: _photoBytes,
      createdAt: widget.existing?.createdAt ?? DateTime.now(),
    );

    if (widget.existing == null) {
      await _vmc.commands.createAdventure(base);
    } else {
      await _vmc.commands.updateAdventure(
        base.copyWith(id: widget.existing!.id),
      );
    }

    if (_vmc.state.message.value != null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                const SizedBox(width: 8),
                Expanded(child: Text(_vmc.state.message.value!)),
              ],
            ),
            backgroundColor: Colors.redAccent,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 3),
          ),
        );
      }
      return;
    }

    if (mounted) context.pop(base);
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.existing != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Editar Aventura' : 'Nova Aventura'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Form(
                key: _formKey,
                child: Column(
                  //crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Watch((context) {
                      final isExcuting =
                          _utilsVM
                              .commands
                              .getPickedFromCameraCommand
                              .isExecuting
                              .value ||
                          _utilsVM
                              .commands
                              .getPickedFromGalleryCommand
                              .isExecuting
                              .value;

                      if (isExcuting) {
                        return const LinearProgressIndicator();
                      }

                      // Se o usuário já tinha uma imagem, exibe ela até que escolha outra
                      final bytes =
                          _utilsVM.state.pickedImage.value?.bytes ??
                          _photoBytes;

                      final photoUrl = widget.existing?.photoUrl;

                      return AdaptivePhotoPicker(
                        bytes: bytes,
                        imageUrl: photoUrl,
                        onPick: _pickImage,
                        onCapture: _captureImage,
                      );
                    }),
                    // _PhotoPicker(
                    //   bytes: _photoBytes,
                    //   onPick: _pickImage,
                    //   onCapture: _captureImage,
                    // ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _titleCtrl,
                      maxLength: 100,
                      decoration: const InputDecoration(
                        labelText: 'Título',
                        prefixIcon: Icon(Icons.title),
                      ),
                      validator:
                          (v) =>
                              v == null || v.trim().isEmpty
                                  ? 'Informe um título'
                                  : null,
                    ),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _descCtrl,
                      minLines: 3,
                      maxLines: 5,
                      decoration: const InputDecoration(
                        labelText: 'Descrição (opcional)',
                        prefixIcon: Icon(Icons.description),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              final date = await showDatePicker(
                                context: context,
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2100),
                                initialDate: _dateTime,
                              );
                              if (date == null) return;
                              final time = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.fromDateTime(_dateTime),
                              );
                              if (time == null) return;
                              setState(
                                () =>
                                    _dateTime = DateTime(
                                      date.year,
                                      date.month,
                                      date.day,
                                      time.hour,
                                      time.minute,
                                    ),
                              );
                            },
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                labelText: 'Data e Hora',
                                prefixIcon: Icon(Icons.event),
                              ),
                              child: Text(
                                '${_dateTime.day.toString().padLeft(2, '0')}/${_dateTime.month.toString().padLeft(2, '0')}/${_dateTime.year} ${_dateTime.hour.toString().padLeft(2, '0')}:${_dateTime.minute.toString().padLeft(2, '0')}',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Localização',
                            ),
                            child: Watch((context) {
                              // final loc = _utilsVM.state.currentLocation.value;
                              final loc =
                                  _utilsVM.state.currentLocation.value ??
                                  _location;

                              return Text(
                                loc == null
                                    ? 'Não capturada'
                                    : 'Lat: ${loc.latitude.toStringAsFixed(4)}, Lng: ${loc.longitude.toStringAsFixed(4)}',
                              );
                            }),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Watch((context) {
                          final isExcuting =
                              _utilsVM
                                  .commands
                                  .getCurrentLocationCommand
                                  .isExecuting
                                  .value;
                          return ElevatedButton.icon(
                            onPressed: isExcuting ? null : _getLocation,
                            icon: const Icon(
                              Icons.my_location,
                              color: Colors.white,
                            ),
                            label:
                                isExcuting
                                    ? const SizedBox(
                                      width: 18,
                                      height: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                    : const Text('Capturar'),
                          );
                        }),
                        // ElevatedButton.icon(
                        //   onPressed: _loadingLoc ? null : _getLocation,
                        //   icon: const Icon(
                        //     Icons.my_location,
                        //     color: Colors.white,
                        //   ),
                        //   label:
                        //       _loadingLoc
                        //           ? const SizedBox(
                        //             width: 18,
                        //             height: 18,
                        //             child: CircularProgressIndicator(
                        //               strokeWidth: 2,
                        //             ),
                        //           )
                        //           : const Text('Capturar'),
                        // ),
                      ],
                    ),
                    const SizedBox(height: 26),
                    // FilledButton.icon(
                    //   onPressed: _save,
                    //   icon: const Icon(Icons.save, color: Colors.white),
                    //   label: Text(
                    //     isEditing ? 'Salvar alterações' : 'Criar registro',
                    //   ),
                    // ),
                    Watch((context) {
                      final isExecuting =
                          isEditing
                              ? _vmc
                                  .commands
                                  .updateAdventureCommand
                                  .isExecuting
                                  .value
                              : _vmc
                                  .commands
                                  .createAdventureCommand
                                  .isExecuting
                                  .value;
                      // widget.submitCommand.isExecuting.value;
                      return FilledButton.icon(
                        icon: const Icon(Icons.save, color: Colors.white),
                        onPressed: isExecuting ? null : _save,
                        label:
                            isExecuting
                                ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                                : Text(
                                  isEditing
                                      ? 'Salvar Alterações'
                                      : 'Criar registro',
                                ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoPicker extends StatelessWidget {
  final Uint8List? bytes;
  final VoidCallback onPick;
  final VoidCallback onCapture;
  const _PhotoPicker({
    required this.bytes,
    required this.onPick,
    required this.onCapture,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AspectRatio(
          aspectRatio: 16 / 9,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: Theme.of(context).colorScheme.primaryContainer,
              child:
                  bytes == null
                      ? const Center(
                        child: Icon(Icons.photo, size: 64, color: Colors.white),
                      )
                      : Image.memory(bytes!, fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onPick,
                icon: const Icon(Icons.photo_library),
                label: const Text('Galeria'),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onCapture,
                icon: const Icon(Icons.photo_camera),
                label: const Text('Câmera'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
