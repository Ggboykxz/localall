import 'package:equatable/equatable.dart';

enum UserRole { owner, renter, admin }

class User extends Equatable {
  final String id;
  final String email;
  final String name;
  final String? phone;
  final String? photoUrl;
  final String? address;
  final UserRole role;
  final bool isVerified;
  final double rating;
  final int totalRatings;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final bool isActive;
  final Map<String, dynamic>? metadata;

  const User({
    required this.id,
    required this.email,
    required this.name,
    this.phone,
    this.photoUrl,
    this.address,
    this.role = UserRole.renter,
    this.isVerified = false,
    this.rating = 0.0,
    this.totalRatings = 0,
    required this.createdAt,
    this.lastLoginAt,
    this.isActive = true,
    this.metadata,
  });

  User copyWith({
    String? id,
    String? email,
    String? name,
    String? phone,
    String? photoUrl,
    String? address,
    UserRole? role,
    bool? isVerified,
    double? rating,
    int? totalRatings,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    bool? isActive,
    Map<String, dynamic>? metadata,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      photoUrl: photoUrl ?? this.photoUrl,
      address: address ?? this.address,
      role: role ?? this.role,
      isVerified: isVerified ?? this.isVerified,
      rating: rating ?? this.rating,
      totalRatings: totalRatings ?? this.totalRatings,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      isActive: isActive ?? this.isActive,
      metadata: metadata ?? this.metadata,
    );
  }

  @override
  List<Object?> get props => [
        id,
        email,
        name,
        phone,
        photoUrl,
        address,
        role,
        isVerified,
        rating,
        totalRatings,
        createdAt,
        lastLoginAt,
        isActive,
        metadata,
      ];
}