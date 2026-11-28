import 'package:flutter_app_tyba/domain/domain.dart';

class UniversityRepositoryImpl implements UniversityRepository {
  final UniversityDatasource datasource;

  new({required this.datasource});

  @override
  Future<CustomResponseModel<List<UniversityModel>>> getAllUniversities({
    required int page,
    int pageSize = 20,
  }) async {
    return await datasource.getAllUniversities(page: page, pageSize: pageSize);
  }
}
