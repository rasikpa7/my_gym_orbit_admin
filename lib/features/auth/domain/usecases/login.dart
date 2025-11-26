import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';
import 'package:injectable/injectable.dart';

@injectable
class Login {
  final AuthRepository repository;

  Login(this.repository);

  Future<Either<Failure, UserModel>> call(LoginParams params) async {
    return await repository.login(params.email, params.password);
  }
}

class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [email, password];
}
