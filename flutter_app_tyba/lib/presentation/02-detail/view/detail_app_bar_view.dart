import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';
import 'package:go_router/go_router.dart';

class DetailAppBarView extends StatelessWidget {
  const DetailAppBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: .start,
      children: [
        //! Botón - atras
        BackButton(
          onPressed: () {
            if (!context.canPop()) {
              context.go(HomeListPage.path);
              return;
            }
            context.pop();
          },
        ),
        //! Titulo
        Text(
          'Detalle',
          style: textTheme.titleLarge?.copyWith(fontWeight: .w600),
        ),
      ],
    );
  }
}
