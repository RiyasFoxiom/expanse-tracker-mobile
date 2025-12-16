import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_interview/application/login/login_bloc.dart';
import 'package:test_interview/application/sign_up/signup_bloc.dart';
import 'package:test_interview/application/splash/splash_bloc.dart';
import 'package:test_interview/core/shared_pref.dart';
import 'package:test_interview/domain/core/di/injectable.dart';
import 'package:test_interview/presentation/splash/splash_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // config get it
  await configInjection();

  // initilize shared preferance
  await SharedPref().init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (ctx) => getIt<SplashBloc>()),
        BlocProvider(create: (ctx) => getIt<LoginBloc>()),
        BlocProvider(create: (ctx) => getIt<SignupBloc>()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const SplashView(),
      ),
    );
  }
}
