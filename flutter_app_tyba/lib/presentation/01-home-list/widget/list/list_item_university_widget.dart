import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class ListItemUniversityWidget extends StatelessWidget {
  const ListItemUniversityWidget({
    super.key,
    required this.initialsColors,
    required this.data,
    required this.onTap,
  });

  final ({Color bg, Color txt}) initialsColors;
  final UniversityModel data;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: .center,
        width: .infinity,
        padding: .symmetric(horizontal: 13, vertical: 13),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.outline),
          borderRadius: BorderRadius.all(Radius.circular(17)),
        ),
        child: Row(
          crossAxisAlignment: .center,
          mainAxisAlignment: .spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  //! Iniciales
                  _Initials(
                    initialsColors: initialsColors,
                    data: data,
                    textTheme: textTheme,
                  ),
                  // Espacio
                  spaceHWidget(value: 13),
                  //! Textos - info
                  Flexible(
                    child: _InfoText(data: data, textTheme: textTheme),
                  ),
                ],
              ),
            ),
            // Espacio
            spaceHWidget(value: 5),
            //! Icono
            Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}

class _InfoText extends StatelessWidget {
  const new({required this.data, required this.textTheme});

  final UniversityModel data;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        //! Nombre
        Text(
          data.name,
          maxLines: 1,
          overflow: .ellipsis,
          style: textTheme.titleLarge?.copyWith(fontWeight: .w500),
        ),
        //! Dominios
        Text(data.domainsAsString, maxLines: 1, overflow: .ellipsis),
      ],
    );
  }
}

class _Initials extends StatelessWidget {
  const new({
    required this.data,
    required this.textTheme,
    required this.initialsColors,
  });

  final ({Color bg, Color txt}) initialsColors;
  final UniversityModel data;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .center,
      width: 65,
      height: 65,
      decoration: BoxDecoration(
        color: initialsColors.bg,
        borderRadius: BorderRadius.all(Radius.circular(14)),
      ),
      child: Text(
        data.initials,
        style: textTheme.titleLarge?.copyWith(
          fontWeight: .w700,
          color: initialsColors.txt,
        ),
      ),
    );
  }
}
