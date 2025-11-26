import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/check_auth_status.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/login.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/logout.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/register.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/forgot_password.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/update_profile.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/google_sign_in.dart';
import 'package:gym_orbit_admin/features/auth/domain/usecases/complete_onboarding.dart';
import 'package:injectable/injectable.dart';

import 'auth_event.dart';
import 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final CheckAuthStatus _checkAuthStatus;
  final Login _login;
  final Logout _logout;
  final Register _register;
  final ForgotPassword _forgotPassword;
  final UpdateProfile _updateProfile;
  final GoogleSignIn _googleSignIn;
  final CompleteOnboarding _completeOnboarding;

  AuthBloc({
    required CheckAuthStatus checkAuthStatus,
    required Login login,
    required Logout logout,
    required Register register,
    required ForgotPassword forgotPassword,
    required UpdateProfile updateProfile,
    required GoogleSignIn googleSignIn,
    required CompleteOnboarding completeOnboarding,
  })  : _checkAuthStatus = checkAuthStatus,
        _login = login,
        _logout = logout,
        _register = register,
        _forgotPassword = forgotPassword,
        _updateProfile = updateProfile,
        _googleSignIn = googleSignIn,
        _completeOnboarding = completeOnboarding,
        super(AuthInitial()) {
    on<CheckAuthStatusEvent>(_onCheckAuthStatus);
    on<LoginEvent>(_onLogin);
    on<LogoutEvent>(_onLogout);
    on<RegisterEvent>(_onRegister);
    on<ForgotPasswordEvent>(_onForgotPassword);
    on<UpdateProfileEvent>(_onUpdateProfile);
    on<GoogleSignInEvent>(_onGoogleSignIn);
    on<CompleteOnboardingEvent>(_onCompleteOnboarding);
  }

  Future<void> _onCheckAuthStatus(
    CheckAuthStatusEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _checkAuthStatus();
    
    result.fold(
      (failure) => emit(Unauthenticated()),
      (user) => emit(Authenticated(user: user)),
    );
  }

  Future<void> _onLogin(
    LoginEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _login(LoginParams(
      email: event.email,
      password: event.password,
    ));
    
    result.fold(
      (failure) => emit(AuthError(message: failure.toString())),
      (user) => emit(Authenticated(user: user)),
    );
  }

  Future<void> _onLogout(
    LogoutEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _logout();
    
    result.fold(
      (failure) => emit(AuthError(message: failure.toString())),
      (_) => emit(Unauthenticated()),
    );
  }

  Future<void> _onRegister(
    RegisterEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _register(RegisterParams(
      email: event.email,
      password: event.password,
      firstName: event.firstName,
      lastName: event.lastName,
      role: event.role,
      phoneNumber: event.phoneNumber,
    ));
    
    result.fold(
      (failure) => emit(AuthError(message: failure.toString())),
      (user) => emit(Authenticated(user: user)),
    );
  }

  Future<void> _onForgotPassword(
    ForgotPasswordEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _forgotPassword(ForgotPasswordParams(
      email: event.email,
    ));
    
    result.fold(
      (failure) => emit(AuthError(message: failure.toString())),
      (_) => emit(PasswordResetSent(email: event.email)),
    );
  }

  Future<void> _onUpdateProfile(
    UpdateProfileEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _updateProfile(UpdateProfileParams(
      firstName: event.firstName,
      lastName: event.lastName,
      phoneNumber: event.phoneNumber,
      profileImageUrl: event.profileImageUrl,
    ));
    
    result.fold(
      (failure) => emit(AuthError(message: failure.toString())),
      (user) => emit(ProfileUpdated(user: user)),
    );
  }

  Future<void> _onGoogleSignIn(
    GoogleSignInEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _googleSignIn();
    
    result.fold(
      (failure) {
        emit(AuthError(message: failure.toString()));
      },
      (user) {
        if (user.isFirstTimeLogin) {
          emit(FirstTimeLogin(user: user));
        } else {
          emit(Authenticated(user: user));
        }
      },
    );
  }

  Future<void> _onCompleteOnboarding(
    CompleteOnboardingEvent event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    
    final result = await _completeOnboarding(CompleteOnboardingParams(
      firstName: event.firstName,
      lastName: event.lastName,
      phoneNumber: event.phoneNumber,
      role: event.role,
      organizationName: event.organizationName,
      organizationDescription: event.organizationDescription,
      subscriptionPlan: event.subscriptionPlan,
    ));
    
    result.fold(
      (failure) => emit(AuthError(message: failure.toString())),
      (user) => emit(OnboardingCompleted(user: user)),
    );
  }
}
