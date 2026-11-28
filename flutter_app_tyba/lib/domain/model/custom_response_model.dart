import 'package:flutter_app_tyba/configuration/configuration.dart';

class CustomResponseModel<T> {
  final T? data;
  final ResponseResultTypeEnum responseResultType;
  final ResponseExceptionTypeEnum responseExceptionType;

  CustomResponseModel._({
    required this.data,
    required this.responseResultType,
    required this.responseExceptionType,
  });

  factory CustomResponseModel.success(T data) {
    return CustomResponseModel._(
      data: data,
      responseResultType: .success,
      responseExceptionType: .none,
    );
  }

  factory CustomResponseModel.error(ResponseExceptionTypeEnum exceptionType) {
    return CustomResponseModel._(
      data: null,
      responseResultType: .error,
      responseExceptionType: exceptionType,
    );
  }

  bool hasError() {
    return responseResultType == .error;
  }
}
