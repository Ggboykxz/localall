import '../entities/announcement.dart';

abstract class AnnouncementRepository {
  Future<List<Announcement>> getAnnouncements({
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    String? searchQuery,
    int page = 1,
    int limit = 20,
  });
  
  Future<Announcement> getAnnouncementById(String id);
  Future<List<Announcement>> getMyAnnouncements();
  Future<Announcement> createAnnouncement(Announcement announcement);
  Future<Announcement> updateAnnouncement(Announcement announcement);
  Future<void> deleteAnnouncement(String id);
  Future<List<Announcement>> getFavoriteAnnouncements();
  Future<void> addToFavorites(String announcementId);
  Future<void> removeFromFavorites(String announcementId);
  Future<List<Announcement>> getAnnouncementsByCategory(String category);
  Future<List<Announcement>> getNearbyAnnouncements(double lat, double lng, double radiusKm);
  Future<List<String>> getCategories();
}