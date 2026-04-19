import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/utils/service_locator.dart';
import '../../../../domain/entities/booking.dart';
import '../../../../domain/repositories/booking_repository.dart';
import '../bloc/booking_bloc.dart';

class BookingsListScreen extends StatelessWidget {
  const BookingsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookingBloc(bookingRepository: sl())..add(LoadMyRentals()),
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Mes Réservations'),
            bottom: const TabBar(
              tabs: [
                Tab(text: 'Mes locations'),
                Tab(text: 'Demandes'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _RentalsTab(),
              _RequestsTab(),
            ],
          ),
        ),
      ),
    );
  }
}

class _RentalsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BookingBloc, BookingState>(
      builder: (context, state) {
        if (state is BookingLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is MyRentalsLoaded) {
          if (state.bookings.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.bookmark_border, size: 64, color: AppColors.textSecondary),
                  const SizedBox(height: 16),
                  Text('Aucune location', style: AppTextStyles.h4),
                  const SizedBox(height: 8),
                  Text('Vos locations apparaîtront ici', style: AppTextStyles.bodySmall),
                ],
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.bookings.length,
            itemBuilder: (context, index) => _BookingCard(booking: state.bookings[index]),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _RequestsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BookingBloc(bookingRepository: sl())..add(LoadMyBookingsAsOwner()),
      child: BlocBuilder<BookingBloc, BookingState>(
        builder: (context, state) {
          if (state is BookingLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MyBookingsAsOwnerLoaded) {
            if (state.bookings.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inbox, size: 64, color: AppColors.textSecondary),
                    const SizedBox(height: 16),
                    Text('Aucune demande', style: AppTextStyles.h4),
                    const SizedBox(height: 8),
                    Text('Les demandes de location apparaîtront ici', style: AppTextStyles.bodySmall),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.bookings.length,
              itemBuilder: (context, index) => _BookingCard(booking: state.bookings[index], showActions: true),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  final Booking booking;
  final bool showActions;

  const _BookingCard({required this.booking, this.showActions = false});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: AppColors.shimmerBase,
                  ),
                  child: booking.announcementImage != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(booking.announcementImage!, fit: BoxFit.cover),
                        )
                      : const Icon(Icons.image, color: AppColors.textSecondary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(booking.announcementTitle, style: AppTextStyles.bodyLarge, maxLines: 2),
                      const SizedBox(height: 4),
                      Text('${booking.startDate.day}/${booking.startDate.month} - ${booking.endDate.day}/${booking.endDate.month}', style: AppTextStyles.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(booking.statusText, style: AppTextStyles.bodySmall.copyWith(color: _getStatusColor(booking.status))),
                    Text('${booking.totalAmount.toStringAsFixed(0)} FCA', style: AppTextStyles.h4.copyWith(color: AppColors.primary)),
                  ],
                ),
                if (showActions && booking.status == BookingStatus.pending)
                  Row(
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: const Text('Refuser'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Accepter'),
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending: return AppColors.warning;
      case BookingStatus.confirmed: return AppColors.success;
      case BookingStatus.cancelled: return AppColors.error;
      case BookingStatus.completed: return AppColors.info;
      case BookingStatus.disputed: return AppColors.error;
    }
  }
}