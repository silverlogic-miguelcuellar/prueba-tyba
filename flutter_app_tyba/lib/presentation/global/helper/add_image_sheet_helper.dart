import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

Future<void> showAddImageSheetHelper(
  BuildContext context, {
  required Function() onTakePhoto,
  required Function() onPickFromGallery,
}) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.surface,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (context) {
      return AddImageSheetWidget(
        onTakePhoto: onTakePhoto,
        onPickFromGallery: onPickFromGallery,
      );
    },
  );
}
