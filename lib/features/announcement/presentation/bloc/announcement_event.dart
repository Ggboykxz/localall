part of 'announcement_bloc.dart';

abstract class AnnouncementEvent extends Equatable {
  const AnnouncementEvent();

  @override
  List<Object?> get props => [];
}

class LoadAnnouncements extends AnnouncementEvent {
  final String? category;
  final String? city;
  final double? minPrice;
  final double? maxPrice;
  final String? searchQuery;
  final int page;
  final int limit;

  const LoadAnnouncements({
    this.category,
    this.city,
    this.minPrice,
    this.maxPrice,
    this.searchQuery,
    this.page = 1,
    this.limit = 20,
  });

  @override
  List<Object?> get props => [category, city, minPrice, maxPrice, searchQuery, page, limit];
}

class LoadAnnouncementById extends AnnouncementEvent {
  final String id;

  const LoadAnnouncementById({required this.id});

  @override
  List<Object?> get props => [id];
}

class LoadMyAnnouncements extends AnnouncementEvent {}

class CreateAnnouncement extends AnnouncementEvent {
  final Announcement announcement;

  const CreateAnnouncement({required this.announcement});

  @override
  List<Object?> get props => [announcement];
}

class UpdateAnnouncement extends AnnouncementEvent {
  final Announcement announcement;

  const UpdateAnnouncement({required this.announcement});

  @override
  List<Object?> get props => [announcement];
}

class DeleteAnnouncement extends AnnouncementEvent {
  final String id;

  const DeleteAnnouncement({required this.id});

  @override
  List<Object?> get props => [id];
}

class ToggleFavorite extends AnnouncementEvent {
  final String announcementId;
  final bool isFavorite;

  const ToggleFavorite({required this.announcementId, required this.isFavorite});

  @override
  List<Object?> get props => [announcementId, isFavorite];
}

class LoadFavorites extends AnnouncementEvent {}

class RefreshAnnouncements extends AnnouncementEvent {
  final String? category;
  final String? city;
  final String? searchQuery;

  const RefreshAnnouncements({
    this.category,
    this.city,
    this.searchQuery,
  });

  @override
  List<Object?> get props => [category, city, searchQuery];
}