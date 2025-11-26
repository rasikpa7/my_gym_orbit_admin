import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'organization_model.g.dart';

@JsonSerializable()
class OrganizationModel extends Equatable {
  final String id;
  final String name;
  final String description;
  final String? logoUrl;
  final String ownerId;
  final List<String> memberIds;
  final String subscriptionPlan; // 'free', 'basic', 'premium', 'enterprise'
  final DateTime subscriptionStartDate;
  final DateTime? subscriptionEndDate;
  final bool isActive;
  final Map<String, dynamic>? settings;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String? address;
  final String? phoneNumber;
  final String? email;
  final int maxMembers;
  final List<String> features;

  const OrganizationModel({
    required this.id,
    required this.name,
    required this.description,
    this.logoUrl,
    required this.ownerId,
    required this.memberIds,
    required this.subscriptionPlan,
    required this.subscriptionStartDate,
    this.subscriptionEndDate,
    required this.isActive,
    this.settings,
    required this.createdAt,
    required this.updatedAt,
    this.address,
    this.phoneNumber,
    this.email,
    required this.maxMembers,
    required this.features,
  });

  factory OrganizationModel.fromJson(Map<String, dynamic> json) =>
      _$OrganizationModelFromJson(json);

  Map<String, dynamic> toJson() => _$OrganizationModelToJson(this);

  bool get isFreePlan => subscriptionPlan == 'free';
  bool get isBasicPlan => subscriptionPlan == 'basic';
  bool get isPremiumPlan => subscriptionPlan == 'premium';
  bool get isEnterprisePlan => subscriptionPlan == 'enterprise';

  bool get hasActiveSubscription {
    if (subscriptionEndDate == null) return true;
    return DateTime.now().isBefore(subscriptionEndDate!);
  }

  OrganizationModel copyWith({
    String? id,
    String? name,
    String? description,
    String? logoUrl,
    String? ownerId,
    List<String>? memberIds,
    String? subscriptionPlan,
    DateTime? subscriptionStartDate,
    DateTime? subscriptionEndDate,
    bool? isActive,
    Map<String, dynamic>? settings,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? address,
    String? phoneNumber,
    String? email,
    int? maxMembers,
    List<String>? features,
  }) {
    return OrganizationModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      logoUrl: logoUrl ?? this.logoUrl,
      ownerId: ownerId ?? this.ownerId,
      memberIds: memberIds ?? this.memberIds,
      subscriptionPlan: subscriptionPlan ?? this.subscriptionPlan,
      subscriptionStartDate: subscriptionStartDate ?? this.subscriptionStartDate,
      subscriptionEndDate: subscriptionEndDate ?? this.subscriptionEndDate,
      isActive: isActive ?? this.isActive,
      settings: settings ?? this.settings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      maxMembers: maxMembers ?? this.maxMembers,
      features: features ?? this.features,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        description,
        logoUrl,
        ownerId,
        memberIds,
        subscriptionPlan,
        subscriptionStartDate,
        subscriptionEndDate,
        isActive,
        settings,
        createdAt,
        updatedAt,
        address,
        phoneNumber,
        email,
        maxMembers,
        features,
      ];
}
