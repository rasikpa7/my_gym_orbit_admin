import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateProfile {
  final AuthRepository repository;

  UpdateProfile(this.repository);

  Future<Either<Failure, UserModel>> call(UpdateProfileParams params) async {
    return await repository.updateProfile(
      params.firstName,
      params.lastName,
      params.phoneNumber,
      params.profileImageUrl,
    );
  }
}

class UpdateProfileParams extends Equatable {
  final String firstName;
  final String lastName;
  final String? phoneNumber;
  final String? profileImageUrl;

  const UpdateProfileParams({
    required this.firstName,
    required this.lastName,
    this.phoneNumber,
    this.profileImageUrl,
  });

  @override
  List<Object?> get props => [firstName, lastName, phoneNumber, profileImageUrl];
}
