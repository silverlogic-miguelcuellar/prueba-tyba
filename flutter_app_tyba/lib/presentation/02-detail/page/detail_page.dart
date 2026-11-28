import 'package:flutter/material.dart';
import 'package:flutter_app_tyba/domain/domain.dart';
import 'package:flutter_app_tyba/presentation/presentation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DetailPage extends ConsumerStatefulWidget {
  static String name = 'detail-page';
  static String path = '/$name';

  const DetailPage({super.key, required this.data});

  final UniversityModel data;

  @override
  ConsumerState<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends ConsumerState<DetailPage> {
  late DetailState state;
  late DetailController controller;

  @override
  Widget build(BuildContext context) {
    state = ref.watch(detailControllerProider);
    controller = ref.read(detailControllerProider.notifier);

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
                DetailPhotoImgeView(
                  fileImg: state.fileImg,
                  onUploadImage: () async {
                    await controller.onShowUploadImage(context);
                  },
                ),
                // Espacio
                spaceVWidget(value: 15),
                //! Titulo y Tarjeta con información
                DetailCardInformationView(data: widget.data),
                // Espacio
                spaceVWidget(value: 15),
                //! Númerto de estudiantes y botón guardar
                DetilInputNumberStudentsView(
                  onSaveStudentsCount: () async {
                    await controller.onSaveStudentsCount();
                  },
                ),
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
