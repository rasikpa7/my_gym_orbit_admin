import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'member_model.g.dart';

@JsonSerializable()
class MemberModel extends Equatable {
  final String id;
  final String gymId;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? profileImageUrl;
  final DateTime dateOfBirth;
  final String gender;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final List<String> medicalConditions;
  final List<String> allergies;
  final String membershipPlanId;
  final DateTime membershipStartDate;
  final DateTime membershipEndDate;
  final String membershipStatus; // 'active', 'inactive', 'suspended', 'expired'
  final double? height; // in cm
  final double? weight; // in kg
  final Map<String, dynamic>? fitnessGoals;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final Map<String, dynamic>? preferences;

  const MemberModel({
    required this.id,
    required this.gymId,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.profileImageUrl,
    required this.dateOfBirth,
    required this.gender,
    this.emergencyContactName,
    this.emergencyContactPhone,
    required this.medicalConditions,
    required this.allergies,
    required this.membershipPlanId,
    required this.membershipStartDate,
    required this.membershipEndDate,
    required this.membershipStatus,
    this.height,
    this.weight,
    this.fitnessGoals,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.preferences,
  });

  factory MemberModel.fromJson(Map<String, dynamic> json) =>
      _$MemberModelFromJson(json);

  Map<String, dynamic> toJson() => _$MemberModelToJson(this);

  String get fullName => '$firstName $lastName';

  int get age {
    final now = DateTime.now();
    int age = now.year - dateOfBirth.year;
    if (now.month < dateOfBirth.month ||
        (now.month == dateOfBirth.month && now.day < dateOfBirth.day)) {
      age--;
    }
    return age;
  }

  bool get isMembershipActive => 
      membershipStatus == 'active' && 
      DateTime.now().isBefore(membershipEndDate);

  bool get isMembershipExpired => 
      DateTime.now().isAfter(membershipEndDate);

  MemberModel copyWith({
    String? id,
    String? gymId,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? profileImageUrl,
    DateTime? dateOfBirth,
    String? gender,
    String? emergencyContactName,
    String? emergencyContactPhone,
    List<String>? medicalConditions,
    List<String>? allergies,
    String? membershipPlanId,
    DateTime? membershipStartDate,
    DateTime? membershipEndDate,
    String? membershipStatus,
    double? height,
    double? weight,
    Map<String, dynamic>? fitnessGoals,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    Map<String, dynamic>? preferences,
  }) {
    return MemberModel(
      id: id ?? this.id,
      gymId: gymId ?? this.gymId,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      emergencyContactName: emergencyContactName ?? this.emergencyContactName,
      emergencyContactPhone: emergencyContactPhone ?? this.emergencyContactPhone,
      medicalConditions: medicalConditions ?? this.medicalConditions,
      allergies: allergies ?? this.allergies,
      membershipPlanId: membershipPlanId ?? this.membershipPlanId,
      membershipStartDate: membershipStartDate ?? this.membershipStartDate,
      membershipEndDate: membershipEndDate ?? this.membershipEndDate,
      membershipStatus: membershipStatus ?? this.membershipStatus,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      fitnessGoals: fitnessGoals ?? this.fitnessGoals,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      preferences: preferences ?? this.preferences,
    );
  }

  @override
  List<Object?> get props => [
        id,
        gymId,
        firstName,
        lastName,
        email,
        phoneNumber,
        profileImageUrl,
        dateOfBirth,
        gender,
        emergencyContactName,
        emergencyContactPhone,
        medicalConditions,
        allergies,
        membershipPlanId,
        membershipStartDate,
        membershipEndDate,
        membershipStatus,
        height,
        weight,
        fitnessGoals,
        createdAt,
        updatedAt,
        isActive,
        preferences,
      ];
}
