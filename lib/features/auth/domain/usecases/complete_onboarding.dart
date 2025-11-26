import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';
import 'package:injectable/injectable.dart';

@injectable
class CompleteOnboarding {
  final AuthRepository repository;

  CompleteOnboarding(this.repository);

  Future<Either<Failure, UserModel>> call(CompleteOnboardingParams params) async {
    return await repository.completeOnboarding(
      params.firstName,
      params.lastName,
      params.phoneNumber,
      params.role,
      params.organizationName,
      params.organizationDescription,
      params.subscriptionPlan,
    );
  }
}

class CompleteOnboardingParams extends Equatable {
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String role;
  final String organizationName;
  final String organizationDescription;
  final String subscriptionPlan;

  const CompleteOnboardingParams({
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
