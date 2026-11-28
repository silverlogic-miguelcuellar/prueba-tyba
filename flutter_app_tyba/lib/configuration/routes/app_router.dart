import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';
import 'package:go_router/go_router.dart';

final appRuter = GoRouter(
  initialLocation: HomeListPage.path,
  routes: [
    //! list page
    GoRoute(
      path: HomeListPage.path,
      builder: (context, state) => HomeListPage(),
    ),
    //! detail page
    GoRoute(
      path: DetailPage.path,
      builder: (context, state) {
        final extra = state.extra as UniversityModel;

        return DetailPage(data: extra);
      },
    ),
  ],
);
