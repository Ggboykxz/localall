import '../../domain/entities/booking.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/remote/booking_remote_datasource.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource remoteDataSource;

  BookingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Booking>> getBookings({String? status, int page = 1, int limit = 20}) async {
    final models = await remoteDataSource.getBookings(status: status, page: page, limit: limit);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<Booking>> getMyRentals() async {
    final models = await remoteDataSource.getMyRentals();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<Booking>> getMyBookingsAsOwner() async {
    final models = await remoteDataSource.getMyBookingsAsOwner();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Booking> getBookingById(String id) async {
    final model = await remoteDataSource.getBookingById(id);
    return model.toEntity();
  }

  @override
  Future<Booking> createBooking(Booking booking) async {
    final model = BookingModel.fromEntity(booking);
    final created = await remoteDataSource.createBooking(model);
    return created.toEntity();
  }

  @override
  Future<Booking> updateBookingStatus(String id, BookingStatus status) async {
    final model = await remoteDataSource.updateBookingStatus(id, status.name);
    return model.toEntity();
  }

  @override
  Future<void> cancelBooking(String id) async {
    await remoteDataSource.cancelBooking(id);
  }

  @override
  Future<void> completeBooking(String id) async {
    await remoteDataSource.completeBooking(id);
  }

  @override
  Future<List<DateTime>> getAvailableDates(String announcementId) async {
    final dates = await remoteDataSource.getAvailableDates(announcementId);
    return dates.map((d) => DateTime.parse(d)).toList();
  }

  @override
  Future<bool> checkAvailability(String announcementId, DateTime startDate, DateTime endDate) async {
    return await remoteDataSource.checkAvailability(
      announcementId,
      startDate.toIso8601String(),
      endDate.toIso8601String(),
    );
  }
}