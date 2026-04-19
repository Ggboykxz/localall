import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/service_locator.dart';
import '../../../../domain/repositories/announcement_repository.dart';
import '../bloc/search_bloc.dart';
import '../../../announcement/presentation/widgets/announcement_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  final _scrollController = ScrollController();
  late final SearchBloc _searchBloc;

  @override
  void initState() {
    super.initState();
    _searchBloc = SearchBloc(announcementRepository: sl());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    _searchBloc.close();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _searchBloc.add(LoadMoreResults());
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _searchBloc,
      child: Scaffold(
        appBar: AppBar(
          title: TextField(
            controller: _searchController,
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'Rechercher...',
              border: InputBorder.none,
              hintStyle: TextStyle(color: AppColors.textHint),
            ),
            onSubmitted: (query) {
              _searchBloc.add(SearchAnnouncements(query: query));
            },
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () => _showFilterBottomSheet(context),
            ),
          ],
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, state) {
            if (state is SearchLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is SearchLoaded) {
              if (state.announcements.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.search_off, size: 64, color: AppColors.textSecondary),
                      const SizedBox(height: 16),
                      Text('Aucun résultat pour "${state.query}"', style: AppTextStyles.h4),
                      const SizedBox(height: 8),
                      Text('Essayez avec d\'autres mots-clés', style: AppTextStyles.bodySmall),
                    ],
                  ),
                );
              }
              return ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: state.announcements.length + (state.hasMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == state.announcements.length) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }
                  final announcement = state.announcements[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: AnnouncementCard(
                      announcement: announcement,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/announcement-detail',
                          arguments: announcement.id,
                        );
                      },
                      onFavorite: () {},
                    ),
                  );
                },
              );
            } else if (state is SearchError) {
              return Center(child: Text(state.message));
            }
            return const Center(
              child: Text('Entrez un mot-clé pour rechercher'),
            );
          },
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    String? selectedCategory;
    String? selectedCity;
    RangeValues priceRange = const RangeValues(0, 500000);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => DraggableScrollableSheet(
          initialChildSize: 0.7,
          minChildSize: 0.5,
          maxChildSize: 0.9,
          expand: false,
          builder: (context, scrollController) => SingleChildScrollView(
            controller: scrollController,
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Filtres', style: AppTextStyles.h3),
                    TextButton(
                      onPressed: () {
                        _searchBloc.add(ClearFilters());
                        Navigator.pop(context);
                      },
                      child: const Text('Réinitialiser'),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text('Catégorie', style: AppTextStyles.h4),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppConstants.categories.map((cat) {
                    final isSelected = selectedCategory == cat;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: isSelected,
                      onSelected: (selected) {
                        setModalState(() {
                          selectedCategory = selected ? cat : null;
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),
                Text('Ville', style: AppTextStyles.h4),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: selectedCity,
                  decoration: const InputDecoration(
                    hintText: 'Sélectionner une ville',
                  ),
                  items: AppConstants.gabonCities
                      .map((city) => DropdownMenuItem(value: city, child: Text(city)))
                      .toList(),
                  onChanged: (value) {
                    setModalState(() {
                      selectedCity = value;
                    });
                  },
                ),
                const SizedBox(height: 24),
                Text('Prix (FCA)', style: AppTextStyles.h4),
                RangeSlider(
                  values: priceRange,
                  min: 0,
                  max: 500000,
                  labels: RangeLabels(
                    priceRange.start.toInt().toString(),
                    priceRange.end.toInt().toString(),
                  ),
                  onChanged: (values) {
                    setModalState(() {
                      priceRange = values;
                    });
                  },
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _searchBloc.add(UpdateFilters(
                        filters: SearchFilters(
                          category: selectedCategory,
                          city: selectedCity,
                          minPrice: priceRange.start,
                          maxPrice: priceRange.end,
                        ),
                      ));
                      Navigator.pop(context);
                    },
                    child: const Text('Appliquer les filtres'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}