import 'package:dartz/dartz.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/features/auth/domain/repositories/auth_repository.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';
import 'package:injectable/injectable.dart';

@injectable
class GoogleSignIn {
  final AuthRepository repository;

  GoogleSignIn(this.repository);

  Future<Either<Failure, UserModel>> call() async {
    return await repository.signInWithGoogle();
  }
}
