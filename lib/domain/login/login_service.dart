import 'package:test_interview/domain/core/failers/failers.dart';
import 'package:test_interview/domain/login/models/login_response.dart';
import 'package:dartz/dartz.dart';

abstract class LoginService {
  Future<Either<MainFailers, LoginResponse>> login({
    required String email,
    required String password,
  });
}
