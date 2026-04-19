part of 'announcement_model.dart';

AnnouncementModel _$AnnouncementModelFromJson(Map<String, dynamic> json) =>
    AnnouncementModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      subCategory: json['sub_category'] as String?,
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      price: (json['price'] as num).toDouble(),
      priceType: json['price_type'] as String? ?? 'daily',
      caution: (json['caution'] as num?)?.toDouble(),
      ownerId: json['owner_id'] as String,
      ownerName: json['owner_name'] as String,
      ownerPhotoUrl: json['owner_photo_url'] as String?,
      ownerRating: (json['owner_rating'] as num?)?.toDouble() ?? 0.0,
      city: json['city'] as String,
      address: json['address'] as String?,
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      status: json['status'] as String? ?? 'active',
      amenities: (json['amenities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      specifications: json['specifications'] as Map<String, dynamic>?,
      viewsCount: (json['views_count'] as num?)?.toInt() ?? 0,
      favoritesCount: (json['favorites_count'] as num?)?.toInt() ?? 0,
      isFavorite: json['is_favorite'] as bool? ?? false,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
      availableFrom: json['available_from'] as String?,
      availableTo: json['available_to'] as String?,
      availableDays: (json['available_days'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$AnnouncementModelToJson(AnnouncementModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'category': instance.category,
      'sub_category': instance.subCategory,
      'images': instance.images,
      'price': instance.price,
      'price_type': instance.priceType,
      'caution': instance.caution,
      'owner_id': instance.ownerId,
      'owner_name': instance.ownerName,
      'owner_photo_url': instance.ownerPhotoUrl,
      'owner_rating': instance.ownerRating,
      'city': instance.city,
      'address': instance.address,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'status': instance.status,
      'amenities': instance.amenities,
      'specifications': instance.specifications,
      'views_count': instance.viewsCount,
      'favorites_count': instance.favoritesCount,
      'is_favorite': instance.isFavorite,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'available_from': instance.availableFrom,
      'available_to': instance.availableTo,
      'available_days': instance.availableDays,
    };