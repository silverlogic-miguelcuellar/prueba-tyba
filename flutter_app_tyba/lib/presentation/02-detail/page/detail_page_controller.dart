import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

const _unset = Object();

class DetailState {
  final bool isLoading;
  final File? fileImg;

  new({required this.isLoading, this.fileImg});

  DetailState copyWith({bool? isLoading, Object? fileImg = _unset}) {
    return DetailState(
      isLoading: isLoading ?? this.isLoading,
      fileImg: fileImg == _unset ? this.fileImg : fileImg as File?,
    );
  }
}

final detailControllerProider =
    NotifierProvider.autoDispose<DetailController, DetailState>(
      DetailController.new,
    );

class DetailController extends Notifier<DetailState> {
  late final TextEditingController studentsCountController;

  @override
  DetailState build() {
    studentsCountController = TextEditingController();

    ref.onDispose(() => _dispose());

    return DetailState(isLoading: false);
  }

  //! Destruir
  void _dispose() {
    studentsCountController.dispose();
  }

  //! Modal - Cargar imagen
  Future<void> onShowUploadImage(BuildContext context) async {
    // Faltó el manejo de permisos especificos y persistir durante la sesión.

    await showAddImageSheetHelper(
      context,
      onTakePhoto: () async {
        final file = await pickImage(.camera);
        if (file == null || !ref.mounted) return;

        state = state.copyWith(fileImg: file);
      },
      onPickFromGallery: () async {
        final file = await pickImage(.gallery);
        if (file == null || !ref.mounted) return;

        state = state.copyWith(fileImg: file);
      },
    );
  }

  Future<File?> pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: source);

    // Cancelado
    if (file == null) return null;

    return File(file.path);
  }

  //! Guardar número de estudiantes
  Future<void> onSaveStudentsCount() async {
    debugPrint('Me faltó implementar :(');
  }
}
