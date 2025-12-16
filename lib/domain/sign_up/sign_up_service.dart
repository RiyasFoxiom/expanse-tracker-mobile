import 'package:dartz/dartz.dart';
import 'package:test_interview/domain/core/failers/failers.dart';
import 'package:test_interview/domain/login/models/login_response.dart';

abstract class SignUpService {
  Future<Either<MainFailers, LoginResponse>> signUp({
    required String fullName,
    required String email,
    required String password,
  });
}
