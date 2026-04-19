import 'package:dio/dio.dart';
import '../../domain/entities/booking.dart';
import '../models/booking_model.dart';

abstract class BookingRemoteDataSource {
  Future<List<BookingModel>> getBookings({String? status, int page, int limit});
  Future<List<BookingModel>> getMyRentals();
  Future<List<BookingModel>> getMyBookingsAsOwner();
  Future<BookingModel> getBookingById(String id);
  Future<BookingModel> createBooking(BookingModel booking);
  Future<BookingModel> updateBookingStatus(String id, String status);
  Future<void> cancelBooking(String id);
  Future<void> completeBooking(String id);
  Future<List<String>> getAvailableDates(String announcementId);
  Future<bool> checkAvailability(String announcementId, String startDate, String endDate);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final Dio dio;

  BookingRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<BookingModel>> getBookings({String? status, int page = 1, int limit = 20}) async {
    try {
      final response = await dio.get('/bookings', queryParameters: {
        if (status != null) 'status': status,
        'page': page,
        'limit': limit,
      });
      return (response.data['data'] as List)
          .map((json) => BookingModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<BookingModel>> getMyRentals() async {
    try {
      final response = await dio.get('/bookings/rentals');
      return (response.data['data'] as List)
          .map((json) => BookingModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<BookingModel>> getMyBookingsAsOwner() async {
    try {
      final response = await dio.get('/bookings/owner');
      return (response.data['data'] as List)
          .map((json) => BookingModel.fromJson(json))
          .toList();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<BookingModel> getBookingById(String id) async {
    try {
      final response = await dio.get('/bookings/$id');
      return BookingModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<BookingModel> createBooking(BookingModel booking) async {
    try {
      final response = await dio.post('/bookings', data: booking.toJson());
      return BookingModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<BookingModel> updateBookingStatus(String id, String status) async {
    try {
      final response = await dio.put('/bookings/$id/status', data: {'status': status});
      return BookingModel.fromJson(response.data['data']);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> cancelBooking(String id) async {
    try {
      await dio.post('/bookings/$id/cancel');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> completeBooking(String id) async {
    try {
      await dio.post('/bookings/$id/complete');
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<List<String>> getAvailableDates(String announcementId) async {
    try {
      final response = await dio.get('/bookings/$announcementId/available-dates');
      return (response.data['data'] as List).cast<String>();
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<bool> checkAvailability(String announcementId, String startDate, String endDate) async {
    try {
      final response = await dio.get('/bookings/$announcementId/check', queryParameters: {
        'start_date': startDate,
        'end_date': endDate,
      });
      return response.data['available'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    return Exception('Erreur de connexion. Veuillez vérifier votre connexion.');
  }
}