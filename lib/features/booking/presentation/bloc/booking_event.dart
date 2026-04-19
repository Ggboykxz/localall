part of 'booking_bloc.dart';

abstract class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class LoadBookings extends BookingEvent {
  final String? status;
  final int page;
  final int limit;

  const LoadBookings({this.status, this.page = 1, this.limit = 20});

  @override
  List<Object?> get props => [status, page, limit];
}

class LoadMyRentals extends BookingEvent {}

class LoadMyBookingsAsOwner extends BookingEvent {}

class CreateBooking extends BookingEvent {
  final Booking booking;

  const CreateBooking({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class UpdateBookingStatus extends BookingEvent {
  final String id;
  final BookingStatus status;

  const UpdateBookingStatus({required this.id, required this.status});

  @override
  List<Object?> get props => [id, status];
}

class CancelBooking extends BookingEvent {
  final String id;

  const CancelBooking({required this.id});

  @override
  List<Object?> get props => [id];
}

class CheckAvailability extends BookingEvent {
  final String announcementId;
  final DateTime startDate;
  final DateTime endDate;

  const CheckAvailability({
    required this.announcementId,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [announcementId, startDate, endDate];
}