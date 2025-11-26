import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class CheckAuthStatusEvent extends AuthEvent {}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  const LoginEvent({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}

class LogoutEvent extends AuthEvent {}

class RegisterEvent extends AuthEvent {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String role;
  final String? phoneNumber;

  const RegisterEvent({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.role,
    this.phoneNumber,
  });

  @override
  List<Object?> get props => [email, password, firstName, lastName, role, phoneNumber];
}

class ForgotPasswordEvent extends AuthEvent {
  final String email;

  const ForgotPasswordEvent({required this.email});

  @override
  List<Object> get props => [email];
}

class ResetPasswordEvent extends AuthEvent {
  final String email;
  final String newPassword;
  final String confirmPassword;

  const ResetPasswordEvent({
    required this.email,
    required this.newPassword,
    required this.confirmPassword,
  });

  @override
  List<Object> get props => [email, newPassword, confirmPassword];
}

class UpdateProfileEvent extends AuthEvent {
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? profileImageUrl;

  const UpdateProfileEvent({
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.profileImageUrl,
  });

  @override
  List<Object?> get props => [firstName, lastName, phoneNumber, profileImageUrl];
}

class GoogleSignInEvent extends AuthEvent {}

class CompleteOnboardingEvent extends AuthEvent {
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String role;
  final String organizationName;
  final String organizationDescription;
  final String subscriptionPlan;

  const CompleteOnboardingEvent({
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    required this.role,
    required this.organizationName,
    required this.organizationDescription,
    required this.subscriptionPlan,
  });

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        phoneNumber,
        role,
        organizationName,
        organizationDescription,
        subscriptionPlan,
      ];
}
