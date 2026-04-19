import 'booking.dart';

abstract class PaymentRepository {
  Future<String> initPayment({
    required double amount,
    required String bookingId,
    required PaymentMethod method,
    required String phone,
  });
  
  Future<PaymentStatus> checkPaymentStatus(String paymentId);
  Future<void> refundPayment(String paymentId, double amount);
  Future<String> initiateMobileMoneyPayment({
    required String phone,
    required double amount,
    required String description,
  });
  Future<String> initiateCashPayment({
    required double amount,
    required String bookingId,
  });
}