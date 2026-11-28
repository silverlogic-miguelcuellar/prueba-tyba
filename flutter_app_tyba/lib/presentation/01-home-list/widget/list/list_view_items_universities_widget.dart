import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class ListViewItemsUniversitiesWidget extends StatelessWidget {
  const ListViewItemsUniversitiesWidget({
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
      child: ListView.separated(
        itemCount: data.length,
        separatorBuilder: (context, index) => spaceVWidget(value: 13),
        itemBuilder: (context, index) {
          // Colores intercalados con % modulo 0, 1, 2, 3 y reinicia a 0
          final avatarColors =
              AppColors.avatars[index % AppColors.avatars.length];

          return ListItemUniversityWidget(
            initialsColors: (bg: avatarColors.$1, txt: avatarColors.$2),
            data: data[index],
            onTap: () {
              onGoToDetail.call(index);
            },
          );
        },
      ),
    );
  }
}
