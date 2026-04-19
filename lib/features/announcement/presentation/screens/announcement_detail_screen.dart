import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../domain/entities/announcement.dart';
import '../bloc/announcement_bloc.dart';

class AnnouncementDetailScreen extends StatefulWidget {
  final String announcementId;

  const AnnouncementDetailScreen({super.key, required this.announcementId});

  @override
  State<AnnouncementDetailScreen> createState() => _AnnouncementDetailScreenState();
}

class _AnnouncementDetailScreenState extends State<AnnouncementDetailScreen> {
  int _currentImageIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    context.read<AnnouncementBloc>().add(LoadAnnouncementById(id: widget.announcementId));
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<AnnouncementBloc, AnnouncementState>(
        builder: (context, state) {
          if (state is AnnouncementLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AnnouncementDetailLoaded) {
            return _buildContent(context, state.announcement);
          } else if (state is AnnouncementError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, Announcement announcement) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) => setState(() => _currentImageIndex = index),
                  itemCount: announcement.images.isEmpty ? 1 : announcement.images.length,
                  itemBuilder: (context, index) {
                    if (announcement.images.isEmpty) {
                      return Container(
                        color: AppColors.shimmerBase,
                        child: const Center(
                          child: Icon(Icons.image, size: 64, color: AppColors.textSecondary),
                        ),
                      );
                    }
                    return Image.network(
                      announcement.images[index],
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.shimmerBase,
                        child: const Icon(Icons.image_not_supported, size: 64),
                      ),
                    );
                  },
                ),
                if (announcement.images.length > 1)
                  Positioned(
                    bottom: 16,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        announcement.images.length,
                        (index) => Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: _currentImageIndex == index
                                ? AppColors.primary
                                : AppColors.surface.withOpacity(0.5),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                announcement.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: announcement.isFavorite ? AppColors.error : AppColors.surface,
              ),
              onPressed: () {
                context.read<AnnouncementBloc>().add(
                      ToggleFavorite(
                        announcementId: announcement.id,
                        isFavorite: announcement.isFavorite,
                      ),
                    );
              },
            ),
            IconButton(
              icon: const Icon(Icons.share, color: AppColors.surface),
              onPressed: () {},
            ),
          ],
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(announcement.title, style: AppTextStyles.h2),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        announcement.category,
                        style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: AppColors.textSecondary),
                    const SizedBox(width: 4),
                    Text('${announcement.city}${announcement.address != null ? ', ${announcement.address}' : ''}',
                        style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary)),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.star, size: 20, color: AppColors.warning),
                    const SizedBox(width: 4),
                    Text(announcement.ownerRating > 0 ? '${announcement.ownerRating.toStringAsFixed(1)} (${announcement.viewsCount} vues)'
                        : 'Nouveau', style: AppTextStyles.bodyMedium),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildPriceItem('Jour', '${announcement.price.toStringAsFixed(0)} FCA'),
                      if (announcement.caution != null)
                        _buildPriceItem('Caution', '${announcement.caution!.toStringAsFixed(0)} FCA'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('Description', style: AppTextStyles.h4),
                const SizedBox(height: 8),
                Text(announcement.description, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 24),
                if (announcement.amenities.isNotEmpty) ...[
                  Text('Équipements', style: AppTextStyles.h4),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: announcement.amenities
                        .map((amenity) => Chip(label: Text(amenity)))
                        .toList(),
                  ),
                  const SizedBox(height: 24),
                ],
                Text('Propriétaire', style: AppTextStyles.h4),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: announcement.ownerPhotoUrl != null
                          ? NetworkImage(announcement.ownerPhotoUrl!)
                          : null,
                      child: announcement.ownerPhotoUrl == null
                          ? const Icon(Icons.person)
                          : null,
                    ),
                    title: Text(announcement.ownerName, style: AppTextStyles.bodyLarge),
                    subtitle: Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: AppColors.warning),
                        const SizedBox(width: 4),
                        Text(announcement.ownerRating > 0
                            ? '${announcement.ownerRating.toStringAsFixed(1)}/5'
                            : 'Pas encore noté', style: AppTextStyles.bodySmall),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.message, color: AppColors.primary),
                      onPressed: () {},
                    ),
                  ),
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPriceItem(String label, String value) {
    return Column(
      children: [
        Text(label, style: AppTextStyles.caption),
        const SizedBox(height: 4),
        Text(value, style: AppTextStyles.h4.copyWith(color: AppColors.primary)),
      ],
    );
  }
}