import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../core/constants/app_constants.dart';

class PaymentService {
  final Dio _dio;

  PaymentService({Dio? dio}) : _dio = dio ?? Dio();

  Future<PaymentResult> initiateMobileMoneyPayment({
    required String phone,
    required double amount,
    required String description,
    required String bookingId,
  }) async {
    try {
      final response = await _dio.post(
        'https://api.cinetpay.com/v1/payment',
        data: {
          'apikey': AppConstants.cinetPayApiKey,
          'site_id': AppConstants.cinetPaySiteId,
          'transaction_id': 'LOCALL-${DateTime.now().millisecondsSinceEpoch}',
          'amount': amount.toInt(),
          'currency': 'XAF',
          'label': description,
          'phone': phone,
          'payment_method': 'MOBILE_MONEY',
          'notify_url': 'https://api.locall.ga/payments/notify',
          'return_url': 'https://locall.ga/payment/return',
          'metadata': {
            'booking_id': bookingId,
          },
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.data['code'] == '00') {
        return PaymentResult(
          success: true,
          paymentId: response.data['transaction_id'],
          message: 'Payment initiated successfully',
          paymentToken: response.data['token'],
        );
      } else {
        return PaymentResult(
          success: false,
          message: response.data['message'] ?? 'Payment failed',
        );
      }
    } on DioException catch (e) {
      debugPrint('Payment error: ${e.message}');
      return PaymentResult(
        success: false,
        message: _handlePaymentError(e),
      );
    }
  }

  Future<PaymentResult> initiateCardPayment({
    required String cardNumber,
    required String expiryDate,
    required String cvv,
    required double amount,
    required String description,
    required String bookingId,
  }) async {
    try {
      final response = await _dio.post(
        'https://api.cinetpay.com/v1/payment',
        data: {
          'apikey': AppConstants.cinetPayApiKey,
          'site_id': AppConstants.cinetPaySiteId,
          'transaction_id': 'LOCALL-${DateTime.now().millisecondsSinceEpoch}',
          'amount': amount.toInt(),
          'currency': 'XAF',
          'label': description,
          'payment_method': 'CARD',
          'card': {
            'number': cardNumber,
            'expiry_date': expiryDate,
            'cvv': cvv,
          },
          'notify_url': 'https://api.locall.ga/payments/notify',
          'return_url': 'https://locall.ga/payment/return',
          'metadata': {
            'booking_id': bookingId,
          },
        },
      );

      if (response.data['code'] == '00') {
        return PaymentResult(
          success: true,
          paymentId: response.data['transaction_id'],
          message: 'Payment initiated successfully',
          paymentToken: response.data['token'],
        );
      } else {
        return PaymentResult(
          success: false,
          message: response.data['message'] ?? 'Payment failed',
        );
      }
    } on DioException catch (e) {
      return PaymentResult(
        success: false,
        message: _handlePaymentError(e),
      );
    }
  }

  Future<PaymentStatusResult> checkPaymentStatus(String paymentId) async {
    try {
      final response = await _dio.get(
        'https://api.cinetpay.com/v1/payment/check',
        queryParameters: {
          'apikey': AppConstants.cinetPayApiKey,
          'site_id': AppConstants.cinetPaySiteId,
          'transaction_id': paymentId,
        },
      );

      if (response.data['code'] == '00') {
        final status = response.data['transaction']['status'];
        return PaymentStatusResult(
          success: true,
          status: _mapPaymentStatus(status),
          amount: (response.data['transaction']['amount'] as num).toDouble(),
        );
      } else {
        return PaymentStatusResult(
          success: false,
          message: response.data['message'],
        );
      }
    } on DioException catch (e) {
      return PaymentStatusResult(
        success: false,
        message: _handlePaymentError(e),
      );
    }
  }

  Future<RefundResult> refundPayment(String paymentId, double amount) async {
    try {
      final response = await _dio.post(
        'https://api.cinetpay.com/v1/payment/refund',
        data: {
          'apikey': AppConstants.cinetPayApiKey,
          'site_id': AppConstants.cinetPaySiteId,
          'transaction_id': paymentId,
          'amount': amount.toInt(),
          'reason': 'Customer request',
        },
      );

      if (response.data['code'] == '00') {
        return RefundResult(success: true, message: 'Refund successful');
      } else {
        return RefundResult(success: false, message: response.data['message']);
      }
    } on DioException catch (e) {
      return RefundResult(success: false, message: _handlePaymentError(e));
    }
  }

  String _handlePaymentError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Délai de connexion dépassé. Vérifiez votre connexion.';
      case DioExceptionType.receiveTimeout:
        return 'Le serveur met trop de temps à répondre.';
      case DioExceptionType.badResponse:
        return 'Erreur du serveur. Veuillez réessayer.';
      default:
        return 'Une erreur est survenue. Veuillez réessayer.';
    }
  }

  PaymentStatus _mapPaymentStatus(int status) {
    switch (status) {
      case 0:
        return PaymentStatus.pending;
      case 1:
        return PaymentStatus.completed;
      case 2:
        return PaymentStatus.failed;
      case 3:
        return PaymentStatus.refunded;
      default:
        return PaymentStatus.unknown;
    }
  }
}

class PaymentResult {
  final bool success;
  final String? paymentId;
  final String message;
  final String? paymentToken;

  PaymentResult({
    required this.success,
    this.paymentId,
    required this.message,
    this.paymentToken,
  });
}

class PaymentStatusResult {
  final bool success;
  final PaymentStatus status;
  final double? amount;
  final String? message;

  PaymentStatusResult({
    required this.success,
    required this.status,
    this.amount,
    this.message,
  });
}

class RefundResult {
  final bool success;
  final String message;

  RefundResult({required this.success, required this.message});
}

enum PaymentStatus {
  pending,
  completed,
  failed,
  refunded,
  unknown,
}