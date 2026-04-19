import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../domain/entities/booking.dart';
import '../../../domain/repositories/booking_repository.dart';

part 'booking_event.dart';
part 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository bookingRepository;

  BookingBloc({required this.bookingRepository}) : super(BookingInitial()) {
    on<LoadBookings>(_onLoadBookings);
    on<LoadMyRentals>(_onLoadMyRentals);
    on<LoadMyBookingsAsOwner>(_onLoadMyBookingsAsOwner);
    on<CreateBooking>(_onCreateBooking);
    on<UpdateBookingStatus>(_onUpdateBookingStatus);
    on<CancelBooking>(_onCancelBooking);
    on<CheckAvailability>(_onCheckAvailability);
  }

  Future<void> _onLoadBookings(
    LoadBookings event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      final bookings = await bookingRepository.getBookings(
        status: event.status,
        page: event.page,
        limit: event.limit,
      );
      emit(BookingsLoaded(bookings: bookings));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onLoadMyRentals(
    LoadMyRentals event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      final bookings = await bookingRepository.getMyRentals();
      emit(MyRentalsLoaded(bookings: bookings));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onLoadMyBookingsAsOwner(
    LoadMyBookingsAsOwner event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      final bookings = await bookingRepository.getMyBookingsAsOwner();
      emit(MyBookingsAsOwnerLoaded(bookings: bookings));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onCreateBooking(
    CreateBooking event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      final booking = await bookingRepository.createBooking(event.booking);
      emit(BookingCreated(booking: booking));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onUpdateBookingStatus(
    UpdateBookingStatus event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      final booking = await bookingRepository.updateBookingStatus(event.id, event.status);
      emit(BookingUpdated(booking: booking));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onCancelBooking(
    CancelBooking event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      await bookingRepository.cancelBooking(event.id);
      emit(BookingCancelled());
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }

  Future<void> _onCheckAvailability(
    CheckAvailability event,
    Emitter<BookingState> emit,
  ) async {
    emit(BookingLoading());
    try {
      final available = await bookingRepository.checkAvailability(
        event.announcementId,
        event.startDate,
        event.endDate,
      );
      emit(AvailabilityChecked(isAvailable: available));
    } catch (e) {
      emit(BookingError(message: e.toString()));
    }
  }
}