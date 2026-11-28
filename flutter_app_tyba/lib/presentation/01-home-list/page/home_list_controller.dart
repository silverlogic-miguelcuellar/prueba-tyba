import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/infrastructure/infraestructure.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeListState {
  final bool isLoading;
  final bool isLoadingMoreData;
  final bool hasLoadError;
  final bool hasMoreData;
  final HomeListUniversitiesViewStateEnum viewDataState;
  final List<UniversityModel> data;

  new({
    required this.isLoading,
    required this.data,
    required this.hasLoadError,
    required this.viewDataState,
    this.isLoadingMoreData = false,
    this.hasMoreData = true,
  });

  HomeListState copyWith({
    bool? isLoading,
    bool? isLoadingMoreData,
    bool? hasLoadError,
    bool? hasMoreData,
    List<UniversityModel>? data,
    HomeListUniversitiesViewStateEnum? viewDataState,
  }) {
    return HomeListState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMoreData: isLoadingMoreData ?? this.isLoadingMoreData,
      data: data ?? this.data,
      hasLoadError: hasLoadError ?? this.hasLoadError,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      viewDataState: viewDataState ?? this.viewDataState,
    );
  }
}

final homeListControllerProider =
    NotifierProvider.autoDispose<HomeListController, HomeListState>(
      HomeListController.new,
    );

class HomeListController extends Notifier<HomeListState> {
  static const _pageSize = 20;
  int _page = 0;

  @override
  HomeListState build() {
    Future.microtask(() => _init());

    ref.onDispose(() => _dispose());

    return HomeListState(
      isLoading: true,
      data: [],
      hasLoadError: false,
      viewDataState: .list,
    );
  }

  //! Inicializar data
  Future<void> _init() async {
    _page = 0;

    final repository = Repositories.instance.repositoryUniversity;
    final result = await repository.getAllUniversities(
      page: _page,
      pageSize: _pageSize,
    );
    final data = result.data;

    if (result.hasError() || data == null) {
      _errorState(result.responseExceptionType);
      return;
    }

    if (!ref.mounted) return;

    state = state.copyWith(
      data: data,
      isLoading: false,
      hasMoreData: data.length == _pageSize,
    );
  }

  //! Disponer
  void _dispose() {}

  //! Reintentar
  Future<void> retry() async {
    state = state.copyWith(hasLoadError: false, isLoading: true);
    await _init();
  }

  //! Cargar el siguiente bloque de universidades
  Future<void> loadMore() async {
    if (!state.hasMoreData || state.isLoadingMoreData || state.isLoading) {
      return;
    }

    state = state.copyWith(isLoadingMoreData: true);

    final repository = Repositories.instance.repositoryUniversity;
    final result = await repository.getAllUniversities(
      page: _page + 1,
      pageSize: _pageSize,
    );
    final newData = result.data;

    if (result.hasError() || newData == null) {
      state = state.copyWith(isLoadingMoreData: false);
      return;
    }

    if (!ref.mounted) return;

    _page++;

    state = state.copyWith(
      data: [...state.data, ...newData],
      isLoadingMoreData: false,
      hasMoreData: newData.length == _pageSize,
    );
  }

  //! Cambiar de tipo de vista - listado o cuadricula
  void _changeStateView(HomeListUniversitiesViewStateEnum newState) {
    state = state.copyWith(viewDataState: newState);
  }

  //! Cambiar a cuadricula
  void onGridView() {
    _changeStateView(.grid);
  }

  //! Cambiar a listado
  void onListView() {
    _changeStateView(.list);
  }

  //! Tratamiento de error en ele estado
  void _errorState(ResponseExceptionTypeEnum errorType) {
    // errorType se usaría para validar tipo de error y que mostrar.
    // Por terminos de tiempo haré el tratamiento de un error generico.

    state = state.copyWith(hasLoadError: true, isLoading: false);
  }

  //! Ir a detalle
  void goToDetail(BuildContext context, int dataIndex) {
    context.push(DetailPage.path, extra: state.data[dataIndex]);
  }
}
