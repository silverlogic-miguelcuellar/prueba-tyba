import 'package:flutter_app_tyba/infrastructure/infraestructure.dart';

class Repositories {
  Repositories._();

  static final Repositories _instance = Repositories._();
  static Repositories get instance => _instance;

  //! Universidades
  late final _datasourceUniversity = UniversityDatasourceJsonImpl();
  late final _repositoryUniversity = UniversityRepositoryImpl(
    datasource: _datasourceUniversity,
  );
  UniversityRepositoryImpl get repositoryUniversity => _repositoryUniversity;
}
