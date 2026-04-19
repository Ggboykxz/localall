part of 'search_bloc.dart';

abstract class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object?> get props => [];
}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchLoaded extends SearchState {
  final List<Announcement> announcements;
  final String query;
  final SearchFilters filters;
  final bool hasMore;
  final int currentPage;

  const SearchLoaded({
    required this.announcements,
    required this.query,
    required this.filters,
    this.hasMore = false,
    this.currentPage = 1,
  });

  @override
  List<Object?> get props => [announcements, query, filters, hasMore, currentPage];
}

class SearchError extends SearchState {
  final String message;

  const SearchError({required this.message});

  @override
  List<Object?> get props => [message];
}