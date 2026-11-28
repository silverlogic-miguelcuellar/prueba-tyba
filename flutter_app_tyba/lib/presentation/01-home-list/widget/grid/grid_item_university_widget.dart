import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class GridItemUniversityWidget extends StatelessWidget {
  const GridItemUniversityWidget({
    super.key,
    required this.width,
    required this.initialsColors,
    required this.data,
    required this.onTap,
  });

  final double width;
  final ({Color bg, Color txt}) initialsColors;
  final UniversityModel data;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final height = 255.0;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.outline),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisSize: .min,
          children: [
            //! Imagen
            _Image(
              height: height * .45,
              initialsColors: initialsColors,
              data: data,
            ),
            //! Textos - info
            Padding(
              padding: .symmetric(horizontal: 13, vertical: 13),
              child: _InfoText(data: data, textTheme: textTheme),
            ),
          ],
        ),
      ),
    );
  }
}

class _Image extends StatelessWidget {
  const _Image({
    required this.height,
    required this.initialsColors,
    required this.data,
  });

  final double height;
  final ({Color bg, Color txt}) initialsColors;
  final UniversityModel data;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: .infinity,
      height: height,
      alignment: .center,
      color: initialsColors.bg,
      child: Text(
        data.initials,
        style: textTheme.displaySmall?.copyWith(
          fontWeight: .w700,
          color: initialsColors.txt,
        ),
      ),
    );
  }
}

class _InfoText extends StatelessWidget {
  const _InfoText({required this.data, required this.textTheme});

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
          maxLines: 2,
          overflow: .ellipsis,
          style: textTheme.titleLarge?.copyWith(fontWeight: .w500),
        ),
        // Espacio
        spaceVWidget(value: 5),
        //! Dominios
        Text(
          data.domainsAsString,
          maxLines: 2,
          overflow: .ellipsis,
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
