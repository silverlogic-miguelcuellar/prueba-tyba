import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class DetailPhotoImgeView extends StatelessWidget {
  const DetailPhotoImgeView({
    super.key,
    required this.onUploadImage,
    this.fileImg,
  });

  final Function() onUploadImage;
  final File? fileImg;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    //! Imagen
    if (fileImg != null) {
      return _PhotoPreview(fileImg: fileImg!, onUploadImage: onUploadImage);
    }

    //! Sin imagen
    return Container(
      width: .infinity,
      alignment: .center,
      padding: .symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.primaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          //! Icono
          Icon(Icons.image_outlined, size: 48, color: AppColors.primary),
          // Espacio
          spaceVWidget(value: 16),
          //! Texto
          Text(
            'Aún no hay imagen',
            style: textTheme.titleMedium?.copyWith(color: AppColors.primary),
          ),
          // Espacio
          spaceVWidget(value: 20),
          //! Botón - subir imagen
          ElevatedButton.icon(
            onPressed: onUploadImage,
            icon: Icon(Icons.camera_alt_outlined, color: AppColors.onPrimary),
            label: Text(
              'Subir imagen',
              style: textTheme.labelLarge?.copyWith(color: AppColors.onPrimary),
            ),
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotoPreview extends StatelessWidget {
  const _PhotoPreview({required this.fileImg, required this.onUploadImage});

  final File fileImg;
  final Function() onUploadImage;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: .infinity,
      height: 220,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: Stack(
        alignment: .bottomCenter,
        children: [
          //! Imagen
          Positioned.fill(child: Image.file(fileImg, fit: .cover)),
          //! Botón - cambiar imagen
          Positioned(
            bottom: 16,
            child: ElevatedButton.icon(
              onPressed: onUploadImage,
              icon: Icon(Icons.camera_alt_outlined, color: AppColors.onPrimary),
              label: Text(
                'Cambiar imagen',
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.onPrimary,
                ),
              ),
              style: ElevatedButton.styleFrom(
                shape: StadiumBorder(),
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
