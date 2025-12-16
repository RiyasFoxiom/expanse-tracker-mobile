part of 'signup_bloc.dart';

@freezed
class SignupEvent with _$SignupEvent {
  const factory SignupEvent.initialize() = Initialize;
  const factory SignupEvent.signUp({
    required String fullName,
    required String email,
    required String password,
  }) = SignUp;
}
