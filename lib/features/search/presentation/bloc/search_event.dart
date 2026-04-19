part of 'search_bloc.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object?> get props => [];
}

class SearchAnnouncements extends SearchEvent {
  final String query;
  final SearchFilters filters;

  const SearchAnnouncements({
    required this.query,
    this.filters = const SearchFilters(),
  });

  @override
  List<Object?> get props => [query, filters];
}

class UpdateFilters extends SearchEvent {
  final SearchFilters filters;

  const UpdateFilters({required this.filters});

  @override
  List<Object?> get props => [filters];
}

class ClearFilters extends SearchEvent {}

class LoadMoreResults extends SearchEvent {}

class SearchFilters extends Equatable {
  final String? category;
  final String? city;
  final double? minPrice;
  final double? maxPrice;

  const SearchFilters({
    this.category,
    this.city,
    this.minPrice,
    this.maxPrice,
  });

  SearchFilters copyWith({
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
  }) {
    return SearchFilters(
      category: category ?? this.category,
      city: city ?? this.city,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
    );
  }

  bool get hasFilters =>
      category != null ||
      city != null ||
      minPrice != null ||
      maxPrice != null;

  @override
  List<Object?> get props => [category, city, minPrice, maxPrice];
}