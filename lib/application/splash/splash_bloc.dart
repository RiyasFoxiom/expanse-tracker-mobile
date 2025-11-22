import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:test_interview/core/shared_pref.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(const SplashState.initial()) {
    on<_Started>((event, emit) async {
      await Future.delayed(const Duration(seconds: 2));

      final pref =  SharedPref();

      final token = await pref.getToken();

      if (token !=null && token != "") {
         emit(const SplashState.navigateToHome());
      } else {
        emit(const SplashState.navigateToLogin());

      }

      // emit(const SplashState.navigateToLogin());
    });
  }
}
