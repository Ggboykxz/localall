import 'package:dio/dio.dart';
import '../../domain/entities/booking.dart';

abstract class PaymentRemoteDataSource {
  Future<Map<String, dynamic>> initPayment({
    required double amount,
    required String bookingId,
    required String method,
    required String phone,
  });
  
  Future<String> checkPaymentStatus(String paymentId);
  Future<void> refundPayment(String paymentId, double amount);
  Future<Map<String, dynamic>> initiateMobileMoneyPayment({
    required String phone,
    required double amount,
    required String description,
  });
}

class PaymentRemoteDataSourceImpl implements PaymentRemoteDataSource {
  final Dio dio;

  PaymentRemoteDataSourceImpl({required this.dio});

  @override
  Future<Map<String, dynamic>> initPayment({
    required double amount,
    required String bookingId,
    required String method,
    required String phone,
  }) async {
    try {
      final response = await dio.post('/payments/init', data: {
        'amount': amount,
        'booking_id': bookingId,
        'method': method,
        'phone': phone,
      });
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<String> checkPaymentStatus(String paymentId) async {
    try {
      final response = await dio.get('/payments/$paymentId/status');
      return response.data['status'];
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<void> refundPayment(String paymentId, double amount) async {
    try {
      await dio.post('/payments/$paymentId/refund', data: {'amount': amount});
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  @override
  Future<Map<String, dynamic>> initiateMobileMoneyPayment({
    required String phone,
    required double amount,
    required String description,
  }) async {
    try {
      final response = await dio.post('/payments/mobile-money', data: {
        'phone': phone,
        'amount': amount,
        'description': description,
      });
      return response.data;
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Exception _handleError(DioException e) {
    return Exception('Erreur de paiement. Veuillez réessayer.');
  }
}