import 'package:dartz/dartz.dart';
import 'package:gym_orbit_admin/core/errors/failures.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserModel>> getCurrentUser();
  Future<Either<Failure, UserModel>> login(String email, String password);
  Future<Either<Failure, UserModel>> signInWithGoogle();
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, UserModel>> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String role,
    String? phoneNumber,
  );
  Future<Either<Failure, void>> forgotPassword(String email);
  Future<Either<Failure, UserModel>> updateProfile(
    String firstName,
    String lastName,
    String? phoneNumber,
    String? profileImageUrl,
  );
  Future<Either<Failure, UserModel>> completeOnboarding(
    String firstName,
    String lastName,
    String? phoneNumber,
    String role,
    String organizationName,
    String organizationDescription,
    String subscriptionPlan,
  );
}
