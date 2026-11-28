import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class HomeListAppBar extends StatelessWidget {
  const HomeListAppBar({super.key, this.onListView, this.onGridView});

  final Function()? onListView;
  final Function()? onGridView;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        //! Titulo
        Text(
          'Universidades',
          style: textTheme.headlineMedium?.copyWith(fontWeight: .w600),
        ),
        //! Acciones
        Row(
          mainAxisAlignment: .center,
          spacing: 10,
          children: [
            //! Botón - listado
            CustomCircleIconButtonWidget(
              icon: Icons.list,
              onPressed: onListView,
            ),
            //! Botón - cuadricula
            CustomCircleIconButtonWidget(
              icon: Icons.grid_view_outlined,
              onPressed: onGridView,
            ),
          ],
        ),
      ],
    );
  }
}
