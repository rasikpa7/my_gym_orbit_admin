import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gym_orbit_admin/core/errors/exceptions.dart';
import 'package:gym_orbit_admin/shared/models/user_model.dart';
import 'package:gym_orbit_admin/shared/models/organization_model.dart';
import 'package:injectable/injectable.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> getCurrentUser();
  Future<UserModel> login(String email, String password);
  Future<UserModel> signInWithGoogle();
  Future<void> logout();
  Future<UserModel> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String role,
    String? phoneNumber,
  );
  Future<void> forgotPassword(String email);
  Future<UserModel> updateProfile(
    String firstName,
    String lastName,
    String? phoneNumber,
    String? profileImageUrl,
  );
  Future<UserModel> completeOnboarding(
    String firstName,
    String lastName,
    String? phoneNumber,
    String role,
    String organizationName,
    String organizationDescription,
    String subscriptionPlan,
  );
}

@LazySingleton(as: AuthRemoteDataSource)
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  final FirebaseFirestore _firestore;

  AuthRemoteDataSourceImpl({
    required FirebaseAuth firebaseAuth,
    required GoogleSignIn googleSignIn,
    required FirebaseFirestore firestore,
  })  : _firebaseAuth = firebaseAuth,
        _googleSignIn = googleSignIn,
        _firestore = firestore;
  
  @override
  Future<UserModel> getCurrentUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        throw const AuthenticationException('No user logged in');
      }
      
      // Get user data from Firestore
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      if (!userDoc.exists) {
        throw const AuthenticationException('User data not found');
      }
      
      return UserModel.fromJson(userDoc.data()!);
    } on FirebaseAuthException catch (e) {
      throw AuthenticationException(e.message ?? 'Authentication failed');
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Server error');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<UserModel> login(String email, String password) async {
    // TODO: Implement Firebase Auth signInWithEmailAndPassword
    throw const AuthenticationException('Not implemented yet');
  }

  @override
  Future<void> logout() async {
    try {
      await Future.wait([
        _firebaseAuth.signOut(),
        _googleSignIn.signOut(),
      ]);
    } on FirebaseAuthException catch (e) {
      throw AuthenticationException(e.message ?? 'Logout failed');
    } catch (e) {
      throw ServerException('Unexpected error during logout: $e');
    }
  }

  @override
  Future<UserModel> register(
    String email,
    String password,
    String firstName,
    String lastName,
    String role,
    String? phoneNumber,
  ) async {
    // TODO: Implement Firebase Auth createUserWithEmailAndPassword
    throw const AuthenticationException('Not implemented yet');
  }

  @override
  Future<void> forgotPassword(String email) async {
    // TODO: Implement Firebase Auth sendPasswordResetEmail
    throw const AuthenticationException('Not implemented yet');
  }

  @override
  Future<UserModel> updateProfile(
    String firstName,
    String lastName,
    String? phoneNumber,
    String? profileImageUrl,
  ) async {
    // TODO: Implement Firebase Auth updateProfile
    throw const AuthenticationException('Not implemented yet');
  }

  @override
  Future<UserModel> signInWithGoogle() async {
    try {
      // Trigger the authentication flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw const AuthenticationException('Google sign-in was cancelled');
      }

      // Obtain the auth details from the request
      final GoogleSignInAuthentication googleAuth = await googleUser.authentication;

      // Create a new credential
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Sign in to Firebase with the Google credential
      final UserCredential userCredential = await _firebaseAuth.signInWithCredential(credential);
      final User? user = userCredential.user;
      
      if (user == null) {
        throw const AuthenticationException('Failed to sign in with Google');
      }

      // Check if user exists in Firestore
      final userDoc = await _firestore.collection('users').doc(user.uid).get();
      
      if (userDoc.exists) {
        // User exists, return existing user data
        return UserModel.fromJson(userDoc.data()!);
      } else {
        // New user, create user document with first-time login flag
        final newUser = UserModel(
          id: user.uid,
          email: user.email ?? '',
          firstName: user.displayName?.split(' ').first ?? '',
          lastName: user.displayName?.split(' ').skip(1).join(' ') ?? '',
          profileImageUrl: user.photoURL,
          role: 'owner', // Default role for new users
          gymIds: [],
          phoneNumber: user.phoneNumber,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
          isActive: true,
          isFirstTimeLogin: true,
          organizationId: null,
        );

        // Save user to Firestore
        await _firestore.collection('users').doc(user.uid).set(newUser.toJson());
        
        return newUser;
      }
    } on FirebaseAuthException catch (e) {
      throw AuthenticationException(e.message ?? 'Google authentication failed');
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Server error');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<UserModel> completeOnboarding(
    String firstName,
    String lastName,
    String? phoneNumber,
    String role,
    String organizationName,
    String organizationDescription,
    String subscriptionPlan,
  ) async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        throw const AuthenticationException('No user logged in');
      }

      // Create organization
      final organizationId = _firestore.collection('organizations').doc().id;
      final organization = OrganizationModel(
        id: organizationId,
        name: organizationName,
        description: organizationDescription,
        ownerId: user.uid,
        memberIds: [user.uid],
        subscriptionPlan: subscriptionPlan,
        subscriptionStartDate: DateTime.now(),
        subscriptionEndDate: subscriptionPlan == 'free' ? null : DateTime.now().add(const Duration(days: 30)),
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        maxMembers: _getMaxMembersForPlan(subscriptionPlan),
        features: _getFeaturesForPlan(subscriptionPlan),
      );

      // Save organization to Firestore
      await _firestore.collection('organizations').doc(organizationId).set(organization.toJson());

      // Update user with completed onboarding data
      final updatedUser = UserModel(
        id: user.uid,
        email: user.email ?? '',
        firstName: firstName,
        lastName: lastName,
        profileImageUrl: user.photoURL,
        role: role,
        gymIds: [organizationId],
        phoneNumber: phoneNumber,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        isActive: true,
        isFirstTimeLogin: false,
        organizationId: organizationId,
      );

      // Update user in Firestore
      await _firestore.collection('users').doc(user.uid).set(updatedUser.toJson());

      return updatedUser;
    } on FirebaseAuthException catch (e) {
      throw AuthenticationException(e.message ?? 'Authentication failed');
    } on FirebaseException catch (e) {
      throw ServerException(e.message ?? 'Server error');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  int _getMaxMembersForPlan(String plan) {
    switch (plan) {
      case 'free':
        return 10;
      case 'basic':
        return 50;
      case 'premium':
        return 200;
      default:
        return 10;
    }
  }

  List<String> _getFeaturesForPlan(String plan) {
    switch (plan) {
      case 'free':
        return ['basic_member_management', 'attendance_tracking', 'basic_reports'];
      case 'basic':
        return ['advanced_member_management', 'payment_tracking', 'detailed_reports', 'email_support'];
      case 'premium':
        return ['full_member_management', 'payment_processing', 'advanced_analytics', 'priority_support', 'custom_branding'];
      default:
        return ['basic_member_management'];
    }
  }
}
