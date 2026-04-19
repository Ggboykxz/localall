import 'package:equatable/equatable.dart';

enum AnnouncementStatus { active, inactive, pending, rejected, archived }

enum PriceType { daily, weekly, monthly }

class Announcement extends Equatable {
  final String id;
  final String title;
  final String description;
  final String category;
  final String? subCategory;
  final List<String> images;
  final double price;
  final PriceType priceType;
  final double? caution;
  final String ownerId;
  final String ownerName;
  final String? ownerPhotoUrl;
  final double ownerRating;
  final String city;
  final String? address;
  final double? latitude;
  final double? longitude;
  final AnnouncementStatus status;
  final List<String> amenities;
  final Map<String, dynamic> specifications;
  final int viewsCount;
  final int favoritesCount;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime? updatedAt;
  final DateTime? availableFrom;
  final DateTime? availableTo;
  final List<String> availableDays;

  const Announcement({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    this.subCategory,
    required this.images,
    required this.price,
    this.priceType = PriceType.daily,
    this.caution,
    required this.ownerId,
    required this.ownerName,
    this.ownerPhotoUrl,
    this.ownerRating = 0.0,
    required this.city,
    this.address,
    this.latitude,
    this.longitude,
    this.status = AnnouncementStatus.active,
    this.amenities = const [],
    this.specifications = const {},
    this.viewsCount = 0,
    this.favoritesCount = 0,
    this.isFavorite = false,
    required this.createdAt,
    this.updatedAt,
    this.availableFrom,
    this.availableTo,
    this.availableDays = const ['1', '2', '3', '4', '5', '6', '7'],
  });

  Announcement copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    String? subCategory,
    List<String>? images,
    double? price,
    PriceType? priceType,
    double? caution,
    String? ownerId,
    String? ownerName,
    String? ownerPhotoUrl,
    double? ownerRating,
    String? city,
    String? address,
    double? latitude,
    double? longitude,
    AnnouncementStatus? status,
    List<String>? amenities,
    Map<String, dynamic>? specifications,
    int? viewsCount,
    int? favoritesCount,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? availableFrom,
    DateTime? availableTo,
    List<String>? availableDays,
  }) {
    return Announcement(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      subCategory: subCategory ?? this.subCategory,
      images: images ?? this.images,
      price: price ?? this.price,
      priceType: priceType ?? this.priceType,
      caution: caution ?? this.caution,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      ownerPhotoUrl: ownerPhotoUrl ?? this.ownerPhotoUrl,
      ownerRating: ownerRating ?? this.ownerRating,
      city: city ?? this.city,
      address: address ?? this.address,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      status: status ?? this.status,
      amenities: amenities ?? this.amenities,
      specifications: specifications ?? this.specifications,
      viewsCount: viewsCount ?? this.viewsCount,
      favoritesCount: favoritesCount ?? this.favoritesCount,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      availableFrom: availableFrom ?? this.availableFrom,
      availableTo: availableTo ?? this.availableTo,
      availableDays: availableDays ?? this.availableDays,
    );
  }

  String get formattedPrice => '${price.toStringAsFixed(0)} FCA/jour';

  String? get mainImage => images.isNotEmpty ? images.first : null;

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        subCategory,
        images,
        price,
        priceType,
        caution,
        ownerId,
        ownerName,
        ownerPhotoUrl,
        ownerRating,
        city,
        address,
        latitude,
        longitude,
        status,
        amenities,
        specifications,
        viewsCount,
        favoritesCount,
        isFavorite,
        createdAt,
        updatedAt,
        availableFrom,
        availableTo,
        availableDays,
      ];
}