import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';
import 'package:injectable/injectable.dart';

@injectable
class Register {
  final AuthRepository repository;

  Register(this.repository);

  Future<Either<Failure, UserModel>> call(RegisterParams params) async {
    return await repository.register(
      params.email,
      params.password,
      params.firstName,
      params.lastName,
      params.role,
      params.phoneNumber,
    );
  }
}

class RegisterParams extends Equatable {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String role;
  final String? phoneNumber;

  const RegisterParams({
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
