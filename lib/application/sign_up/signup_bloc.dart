import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:test_interview/core/shared_pref.dart';
import 'package:test_interview/domain/login/models/login_response.dart';
import 'package:test_interview/domain/sign_up/sign_up_service.dart';

part 'signup_event.dart';
part 'signup_state.dart';
part 'signup_bloc.freezed.dart';

@injectable
class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final SignUpService _signUpService;

  SignupBloc(this._signUpService) : super(SignupState.initial()) {
    on<SignUp>((event, emit) async {
      emit(SignupState.loading());

      final result = await _signUpService.signUp(
        fullName: event.fullName,
        email: event.email,
        password: event.password,
      );

      if (result.isLeft()) {
        emit(SignupState.error("sign up failed"));
        return;
      }

      final response = result.getOrElse(() => throw Exception());
      // Save token
      final pref = SharedPref();
      await pref.save(key: "token", value: response.token);

      if (emit.isDone) return;

      emit(SignupState.success(response));
    });
  }

  TextEditingController fullNameCtrl = TextEditingController(),
      emailCtrl = TextEditingController(),
      passCtrl = TextEditingController();
}
