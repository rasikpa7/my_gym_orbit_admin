import 'package:dartz/dartz.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class Logout {
  final AuthRepository repository;

  Logout(this.repository);

  Future<Either<Failure, void>> call() async {
    return await repository.logout();
  }
}
