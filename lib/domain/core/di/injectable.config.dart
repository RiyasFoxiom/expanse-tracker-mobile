// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:test_interview/application/login/login_bloc.dart' as _i648;
import 'package:test_interview/application/sign_up/signup_bloc.dart' as _i375;
import 'package:test_interview/application/splash/splash_bloc.dart' as _i384;
import 'package:test_interview/domain/login/login_service.dart' as _i107;
import 'package:test_interview/domain/sign_up/sign_up_service.dart' as _i578;
import 'package:test_interview/infrastructure/login_repo/login_repository.dart'
    as _i774;
import 'package:test_interview/infrastructure/sign_up_repo/sign_up_repository.dart'
    as _i574;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i384.SplashBloc>(() => _i384.SplashBloc());
    gh.lazySingleton<_i578.SignUpService>(() => _i574.SignUpRepository());
    gh.factory<_i375.SignupBloc>(
      () => _i375.SignupBloc(gh<_i578.SignUpService>()),
    );
    gh.lazySingleton<_i107.LoginService>(() => _i774.LoginRepository());
    gh.factory<_i648.LoginBloc>(
      () => _i648.LoginBloc(gh<_i107.LoginService>()),
    );
    return this;
  }
}
