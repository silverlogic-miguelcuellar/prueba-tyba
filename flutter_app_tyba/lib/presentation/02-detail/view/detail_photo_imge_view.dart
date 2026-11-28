import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class DetailPhotoImgeView extends StatelessWidget {
  const DetailPhotoImgeView({super.key, required this.onUploadImage});

  final VoidCallback onUploadImage;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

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
