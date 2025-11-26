// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'member_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MemberModel _$MemberModelFromJson(Map<String, dynamic> json) => MemberModel(
  id: json['id'] as String,
  gymId: json['gymId'] as String,
  firstName: json['firstName'] as String,
  lastName: json['lastName'] as String,
  email: json['email'] as String,
  phoneNumber: json['phoneNumber'] as String?,
  profileImageUrl: json['profileImageUrl'] as String?,
  dateOfBirth: DateTime.parse(json['dateOfBirth'] as String),
  gender: json['gender'] as String,
  emergencyContactName: json['emergencyContactName'] as String?,
  emergencyContactPhone: json['emergencyContactPhone'] as String?,
  medicalConditions: (json['medicalConditions'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  allergies: (json['allergies'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  membershipPlanId: json['membershipPlanId'] as String,
  membershipStartDate: DateTime.parse(json['membershipStartDate'] as String),
  membershipEndDate: DateTime.parse(json['membershipEndDate'] as String),
  membershipStatus: json['membershipStatus'] as String,
  height: (json['height'] as num?)?.toDouble(),
  weight: (json['weight'] as num?)?.toDouble(),
  fitnessGoals: json['fitnessGoals'] as Map<String, dynamic>?,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isActive: json['isActive'] as bool,
  preferences: json['preferences'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$MemberModelToJson(MemberModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'gymId': instance.gymId,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'email': instance.email,
      'phoneNumber': instance.phoneNumber,
      'profileImageUrl': instance.profileImageUrl,
      'dateOfBirth': instance.dateOfBirth.toIso8601String(),
      'gender': instance.gender,
      'emergencyContactName': instance.emergencyContactName,
      'emergencyContactPhone': instance.emergencyContactPhone,
      'medicalConditions': instance.medicalConditions,
      'allergies': instance.allergies,
      'membershipPlanId': instance.membershipPlanId,
      'membershipStartDate': instance.membershipStartDate.toIso8601String(),
      'membershipEndDate': instance.membershipEndDate.toIso8601String(),
      'membershipStatus': instance.membershipStatus,
      'height': instance.height,
      'weight': instance.weight,
      'fitnessGoals': instance.fitnessGoals,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isActive': instance.isActive,
      'preferences': instance.preferences,
    };
