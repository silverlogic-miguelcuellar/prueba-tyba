import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';

class DetailPage extends StatefulWidget {
  static String name = 'detail-page';
  static String path = '/$name';

  const DetailPage({super.key, required this.data});

  final UniversityModel data;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: .symmetric(horizontal: generalPaddingH()),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                //! App bar
                DetailAppBarView(),
                // Espacio
                spaceVWidget(value: 5),
                //! Imagen
                DetailPhotoImgeView(onUploadImage: () {}),
                // Espacio
                spaceVWidget(value: 15),
                //! Titulo y Tarjeta con información
                DetailCardInformationView(data: widget.data),
                // Espacio
                spaceVWidget(value: 15),
                //! Númerto de estudiantes y botón guardar
                DetilInputNumberStudentsView(),
                // Espacio
                spaceVWidget(value: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
