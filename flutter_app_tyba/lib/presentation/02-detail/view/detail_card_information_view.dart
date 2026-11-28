import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class DetailCardInformationView extends StatelessWidget {
  const DetailCardInformationView({super.key, required this.data});

  final UniversityModel data;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final divider = Divider(height: 1);

    return Column(
      children: [
        //! Nombre
        Align(
          alignment: .centerLeft,
          child: Text(data.name, style: textTheme.headlineMedium),
        ),
        // Espacio
        spaceVWidget(value: 15),
        //! Tarjeta con información
        _cardData(textTheme, divider),
      ],
    );
  }

  Container _cardData(TextTheme textTheme, Divider divider) {
    return Container(
      width: .infinity,
      padding: .symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.outline),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        children: [
          //! Sitio web
          _InfoRow(
            label: 'Sitio web',
            value: data.webPagesAsString,
            textTheme: textTheme,
          ),
          divider,
          //! Dominio
          _InfoRow(
            label: 'Dominio',
            value: data.domainsAsString,
            textTheme: textTheme,
          ),
          divider,
          //! Pais
          _InfoRow(label: 'País', value: data.country, textTheme: textTheme),
          divider,
          //! Codigo
          _InfoRow(
            label: 'Código',
            value: data.alphaTwoCode,
            textTheme: textTheme,
          ),
          divider,
          //! Estado / provincia
          _InfoRow(
            label: 'Estado / provincia',
            value: data.stateProvince ?? 'No especificado',
            textTheme: textTheme,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.textTheme,
  });

  final String label;
  final String value;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          //! Titulo
          Text(
            label,
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          // Espacio
          spaceHWidget(),
          //! Info
          Expanded(
            child: Text(value, textAlign: .end, style: textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
