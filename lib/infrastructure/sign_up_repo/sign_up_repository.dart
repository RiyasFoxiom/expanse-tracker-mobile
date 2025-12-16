import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:test_interview/domain/core/failers/failers.dart';
import 'package:test_interview/domain/core/urls.dart';
import 'package:test_interview/domain/login/models/login_response.dart';
import 'package:test_interview/domain/sign_up/sign_up_service.dart';

@LazySingleton(as: SignUpService)
class SignUpRepository implements SignUpService {
  @override
  Future<Either<MainFailers, LoginResponse>> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final response = await Dio(BaseOptions(baseUrl: baseUrl)).post(
        registerUrl,
        data: {"fullName": fullName, "email": email, "password": password},
      );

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
