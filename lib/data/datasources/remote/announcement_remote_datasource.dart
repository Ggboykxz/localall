import 'package:dio/dio.dart';
import '../../domain/entities/announcement.dart';
import '../models/announcement_model.dart';

abstract class AnnouncementRemoteDataSource {
  Future<List<AnnouncementModel>> getAnnouncements({
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? searchQuery,
    int page,
    int limit,
  });
  
  Future<AnnouncementModel> getAnnouncementById(String id);
  Future<List<AnnouncementModel>> getMyAnnouncements();
  Future<AnnouncementModel> createAnnouncement(AnnouncementModel announcement);
  Future<AnnouncementModel> updateAnnouncement(AnnouncementModel announcement);
  Future<void> deleteAnnouncement(String id);
  Future<List<AnnouncementModel>> getFavoriteAnnouncements();
  Future<void> addToFavorites(String announcementId);
  Future<void> removeFromFavorites(String announcementId);
  Future<List<AnnouncementModel>> getNearbyAnnouncements(double lat, double lng, double radiusKm);
}

class AnnouncementRemoteDataSourceImpl implements AnnouncementRemoteDataSource {
  final Dio dio;

  AnnouncementRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<AnnouncementModel>> getAnnouncements({
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  }) async {
    try {
      final response = await dio.get('/announcements', queryParameters: {
        if (category != null) 'category': category,
        if (city != null) 'city': city,
        if (minPrice != null) 'min_price': minPrice,
        if (maxPrice != null) 'max_price': maxPrice,
        if (searchQuery != null) 'q': searchQuery,
        'page': page,
        'limit': limit,
      });
      return (response.data['data'] as List)
          .map((json) => AnnouncementModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AnnouncementModel> getAnnouncementById(String id) async {
    try {
      final response = await dio.get('/announcements/$id');
      return AnnouncementModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AnnouncementModel>> getMyAnnouncements() async {
    try {
      final response = await dio.get('/announcements/me');
      return (response.data['data'] as List)
          .map((json) => AnnouncementModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AnnouncementModel> createAnnouncement(AnnouncementModel announcement) async {
    try {
      final response = await dio.post('/announcements', data: announcement.toJson());
      return AnnouncementModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<AnnouncementModel> updateAnnouncement(AnnouncementModel announcement) async {
    try {
      final response = await dio.put('/announcements/${announcement.id}', data: announcement.toJson());
      return AnnouncementModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> deleteAnnouncement(String id) async {
    try {
      await dio.delete('/announcements/$id');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AnnouncementModel>> getFavoriteAnnouncements() async {
    try {
      final response = await dio.get('/favorites');
      return (response.data['data'] as List)
          .map((json) => AnnouncementModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> addToFavorites(String announcementId) async {
    try {
      await dio.post('/favorites', data: {'announcement_id': announcementId});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> removeFromFavorites(String announcementId) async {
    try {
      await dio.delete('/favorites/$announcementId');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<AnnouncementModel>> getNearbyAnnouncements(double lat, double lng, double radiusKm) async {
    try {
      final response = await dio.get('/announcements/nearby', queryParameters: {
        'lat': lat,
        'lng': lng,
        'radius': radiusKm,
      });
      return (response.data['data'] as List)
          .map((json) => AnnouncementModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    if (e.response?.statusCode == 404) {
      return Exception('Annonce non trouvée');
    } else if (e.response?.statusCode == 403) {
      return Exception('Accès refusé');
    }
    return Exception('Erreur de connexion. Veuillez vérifier votre connexion.');
  }
}