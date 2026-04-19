import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/announcement.dart';
import '../../../domain/repositories/announcement_repository.dart';

part 'announcement_event.dart';
part 'announcement_state.dart';

class AnnouncementBloc extends Bloc<AnnouncementEvent, AnnouncementState> {
  final AnnouncementRepository announcementRepository;

  AnnouncementBloc({required this.announcementRepository}) : super(AnnouncementInitial()) {
    on<LoadAnnouncements>(_onLoadAnnouncements);
    on<LoadAnnouncementById>(_onLoadAnnouncementById);
    on<LoadMyAnnouncements>(_onLoadMyAnnouncements);
    on<CreateAnnouncement>(_onCreateAnnouncement);
    on<UpdateAnnouncement>(_onUpdateAnnouncement);
    on<DeleteAnnouncement>(_onDeleteAnnouncement);
    on<ToggleFavorite>(_onToggleFavorite);
    on<LoadFavorites>(_onLoadFavorites);
    on<RefreshAnnouncements>(_onRefreshAnnouncements);
  }

  Future<void> _onLoadAnnouncements(
    LoadAnnouncements event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      final announcements = await announcementRepository.getAnnouncements(
        category: event.category,
        city: event.city,
        minPrice: event.minPrice,
        maxPrice: event.maxPrice,
        searchQuery: event.searchQuery,
        page: event.page,
        limit: event.limit,
      );
      emit(AnnouncementLoaded(announcements: announcements));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onLoadAnnouncementById(
    LoadAnnouncementById event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      final announcement = await announcementRepository.getAnnouncementById(event.id);
      emit(AnnouncementDetailLoaded(announcement: announcement));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onLoadMyAnnouncements(
    LoadMyAnnouncements event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      final announcements = await announcementRepository.getMyAnnouncements();
      emit(MyAnnouncementsLoaded(announcements: announcements));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onCreateAnnouncement(
    CreateAnnouncement event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      final announcement = await announcementRepository.createAnnouncement(event.announcement);
      emit(AnnouncementCreated(announcement: announcement));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onUpdateAnnouncement(
    UpdateAnnouncement event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      final announcement = await announcementRepository.updateAnnouncement(event.announcement);
      emit(AnnouncementUpdated(announcement: announcement));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onDeleteAnnouncement(
    DeleteAnnouncement event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      await announcementRepository.deleteAnnouncement(event.id);
      emit(AnnouncementDeleted());
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<AnnouncementState> emit,
  ) async {
    try {
      if (event.isFavorite) {
        await announcementRepository.removeFromFavorites(event.announcementId);
      } else {
        await announcementRepository.addToFavorites(event.announcementId);
      }
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<AnnouncementState> emit,
  ) async {
    emit(AnnouncementLoading());
    try {
      final announcements = await announcementRepository.getFavoriteAnnouncements();
      emit(FavoritesLoaded(announcements: announcements));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }

  Future<void> _onRefreshAnnouncements(
    RefreshAnnouncements event,
    Emitter<AnnouncementState> emit,
  ) async {
    try {
      final announcements = await announcementRepository.getAnnouncements(
        category: event.category,
        city: event.city,
        searchQuery: event.searchQuery,
        page: 1,
        limit: 20,
      );
      emit(AnnouncementLoaded(announcements: announcements));
    } catch (e) {
      emit(AnnouncementError(message: e.toString()));
    }
  }
}