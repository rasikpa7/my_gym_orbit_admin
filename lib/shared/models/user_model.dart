import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_model.g.dart';

@JsonSerializable()
class UserModel extends Equatable {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final String? profileImageUrl;
  final String role; // 'owner' or 'trainer'
  final List<String> gymIds; // For multi-gym support
  final String? phoneNumber;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final Map<String, dynamic>? preferences;
  final bool isFirstTimeLogin;
  final String? organizationId;

  const UserModel({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    this.profileImageUrl,
    required this.role,
    required this.gymIds,
    this.phoneNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.preferences,
    this.isFirstTimeLogin = false,
    this.organizationId,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);

  String get fullName => '$firstName $lastName';

  bool get isOwner => role == 'owner';
  bool get isTrainer => role == 'trainer';

  UserModel copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    String? profileImageUrl,
    String? role,
    List<String>? gymIds,
    String? phoneNumber,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    Map<String, dynamic>? preferences,
    bool? isFirstTimeLogin,
    String? organizationId,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      role: role ?? this.role,
      gymIds: gymIds ?? this.gymIds,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      preferences: preferences ?? this.preferences,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      organizationId: organizationId ?? this.organizationId,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        firstName,
        lastName,
        profileImageUrl,
        role,
        gymIds,
        phoneNumber,
        createdAt,
        updatedAt,
        isActive,
        preferences,
        isFirstTimeLogin,
        organizationId,
      ];
}
