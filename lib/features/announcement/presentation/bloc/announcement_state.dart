part of 'announcement_bloc.dart';

abstract class AnnouncementState extends Equatable {
  const AnnouncementState();

  @override
  List<Object?> get props => [];
}

class AnnouncementInitial extends AnnouncementState {}

class AnnouncementLoading extends AnnouncementState {}

class AnnouncementLoaded extends AnnouncementState {
  final List<Announcement> announcements;

  const AnnouncementLoaded({required this.announcements});

  @override
  List<Object?> get props => [announcements];
}

class AnnouncementDetailLoaded extends AnnouncementState {
  final Announcement announcement;

  const AnnouncementDetailLoaded({required this.announcement});

  @override
  List<Object?> get props => [announcement];
}

class MyAnnouncementsLoaded extends AnnouncementState {
  final List<Announcement> announcements;

  const MyAnnouncementsLoaded({required this.announcements});

  @override
  List<Object?> get props => [announcements];
}

class AnnouncementCreated extends AnnouncementState {
  final Announcement announcement;

  const AnnouncementCreated({required this.announcement});

  @override
  List<Object?> get props => [announcement];
}

class AnnouncementUpdated extends AnnouncementState {
  final Announcement announcement;

  const AnnouncementUpdated({required this.announcement});

  @override
  List<Object?> get props => [announcement];
}

class AnnouncementDeleted extends AnnouncementState {}

class FavoritesLoaded extends AnnouncementState {
  final List<Announcement> announcements;

  const FavoritesLoaded({required this.announcements});

  @override
  List<Object?> get props => [announcements];
}

class AnnouncementError extends AnnouncementState {
  final String message;

  const AnnouncementError({required this.message});

  @override
  List<Object?> get props => [message];
}