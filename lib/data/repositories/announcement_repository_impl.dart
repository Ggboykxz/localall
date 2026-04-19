import '../../domain/entities/announcement.dart';
import '../../domain/repositories/announcement_repository.dart';
import '../datasources/remote/announcement_remote_datasource.dart';
import '../models/announcement_model.dart';

class AnnouncementRepositoryImpl implements AnnouncementRepository {
  final AnnouncementRemoteDataSource remoteDataSource;

  AnnouncementRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Announcement>> getAnnouncements({
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  }) async {
    final models = await remoteDataSource.getAnnouncements(
      category: category,
      city: city,
      minPrice: minPrice,
      maxPrice: maxPrice,
      searchQuery: searchQuery,
      page: page,
      limit: limit,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Announcement> getAnnouncementById(String id) async {
    final model = await remoteDataSource.getAnnouncementById(id);
    return model.toEntity();
  }

  @override
  Future<List<Announcement>> getMyAnnouncements() async {
    final models = await remoteDataSource.getMyAnnouncements();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Announcement> createAnnouncement(Announcement announcement) async {
    final model = AnnouncementModel.fromEntity(announcement);
    final created = await remoteDataSource.createAnnouncement(model);
    return created.toEntity();
  }

  @override
  Future<Announcement> updateAnnouncement(Announcement announcement) async {
    final model = AnnouncementModel.fromEntity(announcement);
    final updated = await remoteDataSource.updateAnnouncement(model);
    return updated.toEntity();
  }

  @override
  Future<void> deleteAnnouncement(String id) async {
    await remoteDataSource.deleteAnnouncement(id);
  }

  @override
  Future<List<Announcement>> getFavoriteAnnouncements() async {
    final models = await remoteDataSource.getFavoriteAnnouncements();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addToFavorites(String announcementId) async {
    await remoteDataSource.addToFavorites(announcementId);
  }

  @override
  Future<void> removeFromFavorites(String announcementId) async {
    await remoteDataSource.removeFromFavorites(announcementId);
  }

  @override
  Future<List<Announcement>> getAnnouncementsByCategory(String category) async {
    final models = await remoteDataSource.getAnnouncements(category: category);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<Announcement>> getNearbyAnnouncements(double lat, double lng, double radiusKm) async {
    final models = await remoteDataSource.getNearbyAnnouncements(lat, lng, radiusKm);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<String>> getCategories() async {
    return [
      'Logement',
      'Véhicule',
      'Matériel',
      'Équipement événementiel',
      'Électroménager',
      'Meubles',
      'Outils',
      'Sports',
      'Loisirs',
      'Autre',
    ];
  }
}