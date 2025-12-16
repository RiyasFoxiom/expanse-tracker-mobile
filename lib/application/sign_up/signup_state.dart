part of 'signup_bloc.dart';

@freezed
class SignupState with _$SignupState {
  const factory SignupState.initial() = _Initial;

  const factory SignupState.loading() = _Loading;

  const factory SignupState.success(LoginResponse response) = _Success;

  const factory SignupState.error(String message) = _Error;
}
