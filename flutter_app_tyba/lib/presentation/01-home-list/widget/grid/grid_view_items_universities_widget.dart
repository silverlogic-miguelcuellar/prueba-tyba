import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class GridViewItemsUniversitiesWidget extends StatelessWidget {
  const GridViewItemsUniversitiesWidget({
    super.key,
    required this.data,
    required this.onLoadMore,
    required this.onGoToDetail,
  });

  final List<UniversityModel> data;
  final VoidCallback onLoadMore;
  final Function(int) onGoToDetail;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        final metrics = notification.metrics;
        final nearTheEnd = metrics.pixels >= metrics.maxScrollExtent - 200;

        if (nearTheEnd) onLoadMore();

        return false;
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 13.0;
          final itemWidth = (constraints.maxWidth - spacing) / 2;

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
              mainAxisExtent: 255,
            ),
            itemCount: data.length,
            itemBuilder: (context, index) {
              // Colores intercalados con % modulo 0, 1, 2, 3 y reinicia a 0
              final avatarColors =
                  AppColors.avatars[index % AppColors.avatars.length];

              return GridItemUniversityWidget(
                width: itemWidth,
                initialsColors: (bg: avatarColors.$1, txt: avatarColors.$2),
                data: data[index],
                onTap: () {
                  onGoToDetail.call(index);
                },
              );
            },
          );
        },
      ),
    );
  }
}
