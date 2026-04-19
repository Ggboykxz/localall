import '../entities/booking.dart';

abstract class BookingRepository {
  Future<List<Booking>> getBookings({
    String? status,
    int page = 1,
    int limit = 20,
  });
  
  Future<List<Booking>> getMyRentals();
  Future<List<Booking>> getMyBookingsAsOwner();
  Future<Booking> getBookingById(String id);
  Future<Booking> createBooking(Booking booking);
  Future<Booking> updateBookingStatus(String id, BookingStatus status);
  Future<void> cancelBooking(String id);
  Future<void> completeBooking(String id);
  Future<List<DateTime>> getAvailableDates(String announcementId);
  Future<bool> checkAvailability(String announcementId, DateTime startDate, DateTime endDate);
}