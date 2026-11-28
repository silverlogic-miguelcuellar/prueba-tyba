import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomeListPage extends ConsumerStatefulWidget {
  static String name = 'home-list-page';
  static String path = '/$name';

  const HomeListPage({super.key});

  @override
  ConsumerState<HomeListPage> createState() => _HomeListPageState();
}

class _HomeListPageState extends ConsumerState<HomeListPage> {
  late HomeListState state;
  late HomeListController controller;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    state = ref.watch(homeListControllerProider);
    controller = ref.read(homeListControllerProider.notifier);

    final viewState = state.viewDataState;
    final isLoading = state.isLoading;

    return Scaffold(
      body: Padding(
        padding: .symmetric(horizontal: generalPaddingH()),
        child: SafeArea(
          child: Column(
            children: [
              //! App bar
              HomeListAppBar(
                onGridView: viewState != .grid && !isLoading
                    ? controller.onGridView
                    : null,
                onListView: viewState != .list && !isLoading
                    ? controller.onListView
                    : null,
              ),
              // Espacio
              spaceVWidget(),
              if (isLoading) ...[
                Expanded(
                  child: Center(
                    child: Text(
                      'Cargando ...',
                      style: textTheme.headlineMedium,
                    ),
                  ),
                ),
              ] else ...[
                //! Listado
                Expanded(
                  child: HomeListUniversitiesView(
                    loadedUniversities: state.data.length,
                    viewDataState: state.viewDataState,
                    isLoadMoreData: state.isLoadingMoreData,
                    data: state.data,
                    onLoadMore: controller.loadMore,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
