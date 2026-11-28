import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class AddImageSheetWidget extends StatelessWidget {
  const AddImageSheetWidget({
    super.key,
    required this.onTakePhoto,
    required this.onPickFromGallery,
  });

  final Function() onTakePhoto;
  final Function() onPickFromGallery;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      top: false,
      child: Padding(
        padding: .symmetric(horizontal: generalPaddingH(), vertical: 16),
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            //! Handle/Decoración
            Align(
              alignment: .center,
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.sheetHandle,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            // Espacio
            spaceVWidget(value: 20),
            //! Titulo
            Text('Agregar imagen', style: textTheme.headlineSmall),
            // Espacio
            spaceVWidget(value: 24),
            //! Opción - tomar foto
            _OptionRow(
              icon: Icons.camera_alt_outlined,
              title: 'Tomar foto',
              subtitle: 'Usar la cámara',
              textTheme: textTheme,
              onTap: () {
                Navigator.of(context).pop();
                onTakePhoto();
              },
            ),
            // Espacio
            spaceVWidget(value: 20),
            //! Opción - elegir galeria
            _OptionRow(
              icon: Icons.image_outlined,
              title: 'Elegir de la galería',
              subtitle: 'Seleccionar una imagen existente',
              textTheme: textTheme,
              onTap: () {
                Navigator.of(context).pop();
                onPickFromGallery();
              },
            ),
            // Espacio
            spaceVWidget(value: 24),
            //! Cancelar
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Cancelar',
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionRow extends StatelessWidget {
  const _OptionRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.textTheme,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final TextTheme textTheme;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          //! Icono
          Container(
            width: 56,
            height: 56,
            alignment: .center,
            decoration: BoxDecoration(
              color: AppColors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          // Espacio
          spaceHWidget(value: 16),
          //! Textos
          Flexible(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(fontWeight: .w600),
                ),
                Text(
                  subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
