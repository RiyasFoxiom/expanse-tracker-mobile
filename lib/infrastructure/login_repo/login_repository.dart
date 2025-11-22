import 'package:dartz/dartz.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:test_interview/domain/core/failers/failers.dart';
import 'package:test_interview/domain/core/urls.dart';
import 'package:test_interview/domain/login/login_service.dart';
import 'package:test_interview/domain/login/models/login_response.dart';

@LazySingleton(as: LoginService)
class LoginRepository implements LoginService {
  @override
  Future<Either<MainFailers, LoginResponse>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await Dio(
        BaseOptions(baseUrl: baseUrl),
      ).post(loginUrl, data: {"email": email, "password": password});

      debugPrint("url ${response.realUri.toString()}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final result = LoginResponse.fromJson(response.data);
        return Right(result);
      } else {
        return Left(MainFailers.serverFailure());
      }
    } catch (e) {
      if (e is DioException) {
        debugPrint("DIO ERROR ====> ${e.response?.data}");
      } else {
        debugPrint(e.toString());
      }
      return const Left(MainFailers.clientFailure());
    }
  }
}
