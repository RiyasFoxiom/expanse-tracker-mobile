import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:test_interview/core/shared_pref.dart';
import 'package:test_interview/domain/login/login_service.dart';
import 'package:test_interview/domain/login/models/login_response.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

@injectable
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginService _loginService;
  LoginBloc(this._loginService) : super(LoginState.initial()) {
    on<Login>((event, emit) async {
      emit(const LoginState.loading());

      final result = await _loginService.login(
        email: event.email,
        password: event.password,
      );

      // Handle Left / Right manually (NO ASYNC inside fold)
      if (result.isLeft()) {
        emit(LoginState.error("Login failed"));
        return;
      }

      // Extract Right value
      final response = result.getOrElse(() => throw Exception());

      // Save token
      final pref = SharedPref();
      await pref.save(key: "token", value: response.token);

      // Before emit, check if event handler is still active
      if (emit.isDone) return;

      emit(LoginState.success(response));
    });
  }

  TextEditingController emailCtrl = TextEditingController(),
      passCtrl = TextEditingController();
}
