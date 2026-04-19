import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/announcement.dart';

part 'announcement_model.g.dart';

@JsonSerializable()
class AnnouncementModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final String? subCategory;
  final List<String> images;
  final double price;
  @JsonKey(name: 'price_type')
  final String priceType;
  final double? caution;
  @JsonKey(name: 'owner_id')
  final String ownerId;
  @JsonKey(name: 'owner_name')
  final String ownerName;
  @JsonKey(name: 'owner_photo_url')
  final String? ownerPhotoUrl;
  @JsonKey(name: 'owner_rating')
  final double ownerRating;
  final String city;
  final String? address;
  final double? latitude;
  final double? longitude;
  final String status;
  final List<String> amenities;
  @JsonKey(name: 'specifications')
  final Map<String, dynamic>? specifications;
  @JsonKey(name: 'views_count')
  final int viewsCount;
  @JsonKey(name: 'favorites_count')
  final int favoritesCount;
  @JsonKey(name: 'is_favorite')
  final bool isFavorite;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'available_from')
  final String? availableFrom;
  @JsonKey(name: 'available_to')
  final String? availableTo;
  @JsonKey(name: 'available_days')
  final List<String>? availableDays;

  AnnouncementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.subCategory,
    required this.images,
    required this.price,
    this.priceType = 'daily',
    this.caution,
    required this.ownerId,
    required this.ownerName,
    this.ownerPhotoUrl,
    this.ownerRating = 0.0,
    required this.city,
    this.address,
    this.latitude,
    this.longitude,
    this.status = 'active',
    this.amenities = const [],
    this.specifications,
    this.viewsCount = 0,
    this.favoritesCount = 0,
    this.isFavorite = false,
    required this.createdAt,
    this.updatedAt,
    this.availableFrom,
    this.availableTo,
    this.availableDays,
  });

  factory AnnouncementModel.fromJson(Map<String, dynamic> json) =>
      _$AnnouncementModelFromJson(json);

  Map<String, dynamic> toJson() => _$AnnouncementModelToJson(this);

  Announcement toEntity() {
    return Announcement(
      id: id,
      title: title,
      description: description,
      category: category,
      subCategory: subCategory,
      images: images,
      price: price,
      priceType: PriceType.values.firstWhere(
        (e) => e.name == priceType,
        orElse: () => PriceType.daily,
      ),
      caution: caution,
      ownerId: ownerId,
      ownerName: ownerName,
      ownerPhotoUrl: ownerPhotoUrl,
      ownerRating: ownerRating,
      city: city,
      address: address,
      latitude: latitude,
      longitude: longitude,
      status: AnnouncementStatus.values.firstWhere(
        (e) => e.name == status,
        orElse: () => AnnouncementStatus.active,
      ),
      amenities: amenities,
      specifications: specifications ?? {},
      viewsCount: viewsCount,
      favoritesCount: favoritesCount,
      isFavorite: isFavorite,
      createdAt: DateTime.parse(createdAt),
      updatedAt: updatedAt != null ? DateTime.parse(updatedAt!) : null,
      availableFrom: availableFrom != null ? DateTime.parse(availableFrom!) : null,
      availableTo: availableTo != null ? DateTime.parse(availableTo!) : null,
      availableDays: availableDays ?? ['1', '2', '3', '4', '5', '6', '7'],
    );
  }

  static AnnouncementModel fromEntity(Announcement entity) {
    return AnnouncementModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      category: entity.category,
      subCategory: entity.subCategory,
      images: entity.images,
      price: entity.price,
      priceType: entity.priceType.name,
      caution: entity.caution,
      ownerId: entity.ownerId,
      ownerName: entity.ownerName,
      ownerPhotoUrl: entity.ownerPhotoUrl,
      ownerRating: entity.ownerRating,
      city: entity.city,
      address: entity.address,
      latitude: entity.latitude,
      longitude: entity.longitude,
      status: entity.status.name,
      amenities: entity.amenities,
      specifications: entity.specifications,
      viewsCount: entity.viewsCount,
      favoritesCount: entity.favoritesCount,
      isFavorite: entity.isFavorite,
      createdAt: entity.createdAt.toIso8601String(),
      updatedAt: entity.updatedAt?.toIso8601String(),
      availableFrom: entity.availableFrom?.toIso8601String(),
      availableTo: entity.availableTo?.toIso8601String(),
      availableDays: entity.availableDays,
    );
  }
}