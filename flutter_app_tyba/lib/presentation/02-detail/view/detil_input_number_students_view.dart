import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class DetilInputNumberStudentsView extends StatelessWidget {
  const DetilInputNumberStudentsView({
    super.key,
    required this.onSaveStudentsCount,
  });

  final Function() onSaveStudentsCount;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        //! Titulo
        Align(
          alignment: .centerLeft,
          child: Text('Número de estudiantes', style: textTheme.titleMedium),
        ),
        //! Input de texto
        CustomTextFieldWidget(
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          controller: TextEditingController(),
        ),
        //Espacio
        spaceVWidget(value: 20),
        //! Botón - Guardar
        SizedBox(
          width: .infinity,
          child: ElevatedButton(
            onPressed: onSaveStudentsCount,
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(),
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
            child: Text(
              'Guardar',
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.onPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
