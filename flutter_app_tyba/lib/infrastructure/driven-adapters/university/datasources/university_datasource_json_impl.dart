import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_app_tyba/configuration/configuration.dart';
import 'package:flutter_app_tyba/domain/domain.dart';

class UniversityDatasourceJsonImpl implements UniversityDatasource {
  List<UniversityModel>? _cache;

  //! Obtiene el listado completo
  Future<List<UniversityModel>> _loadAll() async {
    if (_cache != null) return _cache!;

    final jsonString = await rootBundle.loadString(PathUtil.jsonUniversities);
    final jsonList = jsonDecode(jsonString) as List;

    _cache = jsonList
        .map((e) => UniversityModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return _cache!;
  }

  //! Obtiene listado paginado
  @override
  Future<CustomResponseModel<List<UniversityModel>>> getAllUniversities({
    required int page,
    int pageSize = 20,
  }) async {
    try {
      // Tiempo emulado
      await Future.delayed(Duration(seconds: 2));

      final all = await _loadAll();
      // skip -> elementos a ignorar (emular paginas)
      // take -> elementos que debe tomar despues de los ignorados
      final resultList = all.skip(page * pageSize).take(pageSize).toList();

      return CustomResponseModel.success(resultList);
    } catch (e) {
      debugPrint(e.toString());
      return CustomResponseModel.error(.general);
    }
  }
}
