import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'gym_model.g.dart';

@JsonSerializable()
class GymModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final String country;
  final String? phoneNumber;
  final String? email;
  final String? website;
  final List<String> imageUrls;
  final Map<String, dynamic> operatingHours;
  final List<String> amenities;
  final int maxCapacity;
  final String ownerId;
  final List<String> trainerIds;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final Map<String, dynamic>? settings;

  const GymModel({
    required this.id,
    required this.name,
    required this.description,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    required this.country,
    this.phoneNumber,
    this.email,
    this.website,
    required this.imageUrls,
    required this.operatingHours,
    required this.amenities,
    required this.maxCapacity,
    required this.ownerId,
    required this.trainerIds,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.settings,
  });

  factory GymModel.fromJson(Map<String, dynamic> json) =>
      _$GymModelFromJson(json);

  Map<String, dynamic> toJson() => _$GymModelToJson(this);

  String get fullAddress => '$address, $city, $state $zipCode, $country';

  GymModel copyWith({
    String? id,
    String? name,
    String? description,
    String? address,
    String? city,
    String? state,
    String? zipCode,
    String? country,
    String? phoneNumber,
    String? email,
    String? website,
    List<String>? imageUrls,
    Map<String, dynamic>? operatingHours,
    List<String>? amenities,
    int? maxCapacity,
    String? ownerId,
    List<String>? trainerIds,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    Map<String, dynamic>? settings,
  }) {
    return GymModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      address: address ?? this.address,
      city: city ?? this.city,
      state: state ?? this.state,
      zipCode: zipCode ?? this.zipCode,
      country: country ?? this.country,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      website: website ?? this.website,
      imageUrls: imageUrls ?? this.imageUrls,
      operatingHours: operatingHours ?? this.operatingHours,
      amenities: amenities ?? this.amenities,
      maxCapacity: maxCapacity ?? this.maxCapacity,
      ownerId: ownerId ?? this.ownerId,
      trainerIds: trainerIds ?? this.trainerIds,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      settings: settings ?? this.settings,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        address,
        city,
        state,
        zipCode,
        country,
        phoneNumber,
        email,
        website,
        imageUrls,
        operatingHours,
        amenities,
        maxCapacity,
        ownerId,
        trainerIds,
        createdAt,
        updatedAt,
        isActive,
        settings,
      ];
}
