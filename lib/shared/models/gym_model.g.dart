// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gym_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GymModel _$GymModelFromJson(Map<String, dynamic> json) => GymModel(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String,
  address: json['address'] as String,
  city: json['city'] as String,
  state: json['state'] as String,
  zipCode: json['zipCode'] as String,
  country: json['country'] as String,
  phoneNumber: json['phoneNumber'] as String?,
  email: json['email'] as String?,
  website: json['website'] as String?,
  imageUrls: (json['imageUrls'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  operatingHours: json['operatingHours'] as Map<String, dynamic>,
  amenities: (json['amenities'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  maxCapacity: (json['maxCapacity'] as num).toInt(),
  ownerId: json['ownerId'] as String,
  trainerIds: (json['trainerIds'] as List<dynamic>)
      .map((e) => e as String)
      .toList(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isActive: json['isActive'] as bool,
  settings: json['settings'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$GymModelToJson(GymModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'address': instance.address,
  'city': instance.city,
  'state': instance.state,
  'zipCode': instance.zipCode,
  'country': instance.country,
  'phoneNumber': instance.phoneNumber,
  'email': instance.email,
  'website': instance.website,
  'imageUrls': instance.imageUrls,
  'operatingHours': instance.operatingHours,
  'amenities': instance.amenities,
  'maxCapacity': instance.maxCapacity,
  'ownerId': instance.ownerId,
  'trainerIds': instance.trainerIds,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'isActive': instance.isActive,
  'settings': instance.settings,
};
