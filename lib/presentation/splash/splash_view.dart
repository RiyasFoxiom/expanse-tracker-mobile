import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_interview/application/splash/splash_bloc.dart';
import 'package:test_interview/core/helpers/screen_helper.dart';
import 'package:test_interview/presentation/home/home_view.dart';
import 'package:test_interview/presentation/login/login_view.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashBloc>().add(const SplashEvent.started());
    });
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        state.maybeWhen(
          navigateToLogin: () {
            Screen.openAsNewPage(context, LoginView());
          },
          navigateToHome: () {
            Screen.openAsNewPage(context, HomeView());
          },
          orElse: () {},
        );
      },
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.money_sharp, size: 100),
              const SizedBox(height: 16),
              const Text("Expanse Tracker", style: TextStyle(fontSize: 26)),
            ],
          ),
        ),
      ),
    );
  }
}
