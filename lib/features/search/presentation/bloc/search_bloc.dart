import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/announcement.dart';
import '../../../domain/repositories/announcement_repository.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final AnnouncementRepository announcementRepository;

  SearchBloc({required this.announcementRepository}) : super(SearchInitial()) {
    on<SearchAnnouncements>(_onSearchAnnouncements);
    on<UpdateFilters>(_onUpdateFilters);
    on<ClearFilters>(_onClearFilters);
    on<LoadMoreResults>(_onLoadMoreResults);
  }

  Future<void> _onSearchAnnouncements(
    SearchAnnouncements event,
    Emitter<SearchState> emit,
  ) async {
    emit(SearchLoading());
    try {
      final announcements = await announcementRepository.getAnnouncements(
        category: event.filters.category,
        city: event.filters.city,
        minPrice: event.filters.minPrice,
        maxPrice: event.filters.maxPrice,
        searchQuery: event.query,
        page: 1,
        limit: 20,
      );
      emit(SearchLoaded(
        announcements: announcements,
        query: event.query,
        filters: event.filters,
        hasMore: announcements.length >= 20,
      ));
    } catch (e) {
      emit(SearchError(message: e.toString()));
    }
  }

  Future<void> _onUpdateFilters(
    UpdateFilters event,
    Emitter<SearchState> emit,
  ) async {
    final currentState = state;
    if (currentState is SearchLoaded) {
      emit(SearchLoading());
      try {
        final announcements = await announcementRepository.getAnnouncements(
          category: event.filters.category,
          city: event.filters.city,
          minPrice: event.filters.minPrice,
          maxPrice: event.filters.maxPrice,
          searchQuery: currentState.query,
          page: 1,
          limit: 20,
        );
        emit(SearchLoaded(
          announcements: announcements,
          query: currentState.query,
          filters: event.filters,
          hasMore: announcements.length >= 20,
        ));
      } catch (e) {
        emit(SearchError(message: e.toString()));
      }
    }
  }

  Future<void> _onClearFilters(
    ClearFilters event,
    Emitter<SearchState> emit,
  ) async {
    final currentState = state;
    if (currentState is SearchLoaded) {
      emit(SearchLoading());
      try {
        final announcements = await announcementRepository.getAnnouncements(
          searchQuery: currentState.query,
          page: 1,
          limit: 20,
        );
        emit(SearchLoaded(
          announcements: announcements,
          query: currentState.query,
          filters: const SearchFilters(),
          hasMore: announcements.length >= 20,
        ));
      } catch (e) {
        emit(SearchError(message: e.toString()));
      }
    }
  }

  Future<void> _onLoadMoreResults(
    LoadMoreResults event,
    Emitter<SearchState> emit,
  ) async {
    final currentState = state;
    if (currentState is SearchLoaded && currentState.hasMore) {
      try {
        final moreAnnouncements = await announcementRepository.getAnnouncements(
          category: currentState.filters.category,
          city: currentState.filters.city,
          minPrice: currentState.filters.minPrice,
          maxPrice: currentState.filters.maxPrice,
          searchQuery: currentState.query,
          page: currentState.currentPage + 1,
          limit: 20,
        );
        emit(SearchLoaded(
          announcements: [...currentState.announcements, ...moreAnnouncements],
          query: currentState.query,
          filters: currentState.filters,
          hasMore: moreAnnouncements.length >= 20,
          currentPage: currentState.currentPage + 1,
        ));
      } catch (e) {
        emit(SearchError(message: e.toString()));
      }
    }
  }
}