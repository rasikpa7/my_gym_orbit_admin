// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:gym_orbit_admin/core/di/firebase_module.dart' as _i1015;
import 'package:gym_orbit_admin/features/auth/data/datasources/auth_remote_datasource.dart'
    as _i961;
import 'package:gym_orbit_admin/features/auth/data/repositories/auth_repository_impl.dart'
    as _i535;
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart'
    as _i1058;
import 'package:gym_orbit_admin/features/auth/domain/usecases/check_auth_status.dart'
    as _i905;
import 'package:gym_orbit_admin/features/auth/domain/usecases/complete_onboarding.dart'
    as _i622;
import 'package:gym_orbit_admin/features/auth/domain/usecases/forgot_password.dart'
    as _i324;
import 'package:gym_orbit_admin/features/auth/domain/usecases/google_sign_in.dart'
    as _i993;
import 'package:gym_orbit_admin/features/auth/domain/usecases/login.dart'
    as _i933;
import 'package:gym_orbit_admin/features/auth/domain/usecases/logout.dart'
    as _i160;
import 'package:gym_orbit_admin/features/auth/domain/usecases/register.dart'
    as _i842;
import 'package:gym_orbit_admin/features/auth/domain/usecases/update_profile.dart'
    as _i1025;
import 'package:gym_orbit_admin/features/auth/presentation/bloc/auth_bloc.dart'
    as _i119;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final firebaseModule = _$FirebaseModule();
    gh.lazySingleton<_i59.FirebaseAuth>(() => firebaseModule.firebaseAuth);
    gh.lazySingleton<_i116.GoogleSignIn>(() => firebaseModule.googleSignIn);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => firebaseModule.firestore);
    gh.lazySingleton<_i961.AuthRemoteDataSource>(
      () => _i961.AuthRemoteDataSourceImpl(
        firebaseAuth: gh<_i59.FirebaseAuth>(),
        googleSignIn: gh<_i116.GoogleSignIn>(),
        firestore: gh<_i974.FirebaseFirestore>(),
      ),
    );
    gh.lazySingleton<_i1058.AuthRepository>(
      () => _i535.AuthRepositoryImpl(
        remoteDataSource: gh<_i961.AuthRemoteDataSource>(),
      ),
    );
    gh.factory<_i1025.UpdateProfile>(
      () => _i1025.UpdateProfile(gh<_i1058.AuthRepository>()),
    );
    gh.factory<_i324.ForgotPassword>(
      () => _i324.ForgotPassword(gh<_i1058.AuthRepository>()),
    );
    gh.factory<_i933.Login>(() => _i933.Login(gh<_i1058.AuthRepository>()));
    gh.factory<_i842.Register>(
      () => _i842.Register(gh<_i1058.AuthRepository>()),
    );
    gh.factory<_i905.CheckAuthStatus>(
      () => _i905.CheckAuthStatus(gh<_i1058.AuthRepository>()),
    );
    gh.factory<_i622.CompleteOnboarding>(
      () => _i622.CompleteOnboarding(gh<_i1058.AuthRepository>()),
    );
    gh.factory<_i160.Logout>(() => _i160.Logout(gh<_i1058.AuthRepository>()));
    gh.factory<_i993.GoogleSignIn>(
      () => _i993.GoogleSignIn(gh<_i1058.AuthRepository>()),
    );
    gh.factory<_i119.AuthBloc>(
      () => _i119.AuthBloc(
        checkAuthStatus: gh<_i905.CheckAuthStatus>(),
        login: gh<_i933.Login>(),
        logout: gh<_i160.Logout>(),
        register: gh<_i842.Register>(),
        forgotPassword: gh<_i324.ForgotPassword>(),
        updateProfile: gh<_i1025.UpdateProfile>(),
        googleSignIn: gh<_i993.GoogleSignIn>(),
        completeOnboarding: gh<_i622.CompleteOnboarding>(),
      ),
    );
    return this;
  }
}

class _$FirebaseModule extends _i1015.FirebaseModule {}
