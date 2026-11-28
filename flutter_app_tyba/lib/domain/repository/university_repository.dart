import 'package:flutter_app_tyba/domain/domain.dart';

abstract class UniversityRepository {
  Future<CustomResponseModel<List<UniversityModel>>> getAllUniversities({
    required int page,
    int pageSize = 20,
  });
}
