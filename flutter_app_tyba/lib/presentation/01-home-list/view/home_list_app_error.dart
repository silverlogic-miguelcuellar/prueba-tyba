import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/presentation/global/widget/space_widget.dart';

class HomeListAppError extends StatelessWidget {
  const HomeListAppError({super.key, required this.retry});

  final Function() retry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: .center,
      mainAxisAlignment: .center,
      children: [
        //! Titulo
        Text(
          'No pudimos cargar las universidades',
          textAlign: .center,
          style: textTheme.titleLarge,
        ),
        // Espacio
        spaceVWidget(value: 8),
        //! Sub titulo
        Text(
          'Revisa tu conexión a internet e inténtalo de nuevo.',
          textAlign: .center,
          style: textTheme.bodyMedium,
        ),
        spaceVWidget(value: 15),
        //! Botón - reintentar
        ElevatedButton(
          onPressed: retry,
          child: Text(
            'Reintentar',
            style: textTheme.titleMedium?.copyWith(color: AppColors.onPrimary),
          ),
        ),
      ],
    );
  }
}
