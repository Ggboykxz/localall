part of 'booking_bloc.dart';

abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingsLoaded extends BookingState {
  final List<Booking> bookings;

  const BookingsLoaded({required this.bookings});

  @override
  List<Object?> get props => [bookings];
}

class MyRentalsLoaded extends BookingState {
  final List<Booking> bookings;

  const MyRentalsLoaded({required this.bookings});

  @override
  List<Object?> get props => [bookings];
}

class MyBookingsAsOwnerLoaded extends BookingState {
  final List<Booking> bookings;

  const MyBookingsAsOwnerLoaded({required this.bookings});

  @override
  List<Object?> get props => [bookings];
}

class BookingCreated extends BookingState {
  final Booking booking;

  const BookingCreated({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class BookingUpdated extends BookingState {
  final Booking booking;

  const BookingUpdated({required this.booking});

  @override
  List<Object?> get props => [booking];
}

class BookingCancelled extends BookingState {}

class AvailabilityChecked extends BookingState {
  final bool isAvailable;

  const AvailabilityChecked({required this.isAvailable});

  @override
  List<Object?> get props => [isAvailable];
}

class BookingError extends BookingState {
  final String message;

  const BookingError({required this.message});

  @override
  List<Object?> get props => [message];
}