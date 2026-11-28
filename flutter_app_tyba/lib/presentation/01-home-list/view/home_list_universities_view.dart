import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class HomeListUniversitiesView extends StatelessWidget {
  const HomeListUniversitiesView({
    super.key,
    required this.loadedUniversities,
    required this.viewDataState,
    required this.isLoadMoreData,
    required this.data,
    required this.onLoadMore,
    required this.onGoToDetail,
  });

  final int loadedUniversities;
  final HomeListUniversitiesViewStateEnum viewDataState;
  final bool isLoadMoreData;
  final List<UniversityModel> data;
  final VoidCallback onLoadMore;
  final Function(int) onGoToDetail;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        //! Sub titulo
        Align(
          alignment: .centerLeft,
          child: Text(
            '$loadedUniversities universidades cargadas',
            style: textTheme.bodyLarge?.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ),
        // Espacio
        spaceVWidget(),
        Expanded(
          child: switch (viewDataState) {
            //! Listado
            .list => ListViewItemsUniversitiesWidget(
              data: data,
              onLoadMore: onLoadMore,
              onGoToDetail: onGoToDetail,
            ),
            //! Cuadricula
            .grid => GridViewItemsUniversitiesWidget(
              data: data,
              onLoadMore: onLoadMore,
              onGoToDetail: onGoToDetail,
            ),
          },
        ),
        //! Cargando más data
        if (isLoadMoreData) ...[
          spaceVWidget(),
          const CircularProgressIndicator(),
          spaceVWidget(value: 5),
        ],
      ],
    );
  }
}
