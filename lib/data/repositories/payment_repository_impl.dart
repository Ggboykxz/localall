import '../../domain/entities/booking.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/remote/payment_remote_datasource.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource remoteDataSource;

  PaymentRepositoryImpl({required this.remoteDataSource});

  @override
  Future<String> initPayment({
    required double amount,
    required String bookingId,
    required PaymentMethod method,
    required String phone,
  }) async {
    final response = await remoteDataSource.initPayment(
      amount: amount,
      bookingId: bookingId,
      method: method.name,
      phone: phone,
    );
    return response['payment_id'];
  }

  @override
  Future<PaymentStatus> checkPaymentStatus(String paymentId) async {
    final status = await remoteDataSource.checkPaymentStatus(paymentId);
    return PaymentStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => PaymentStatus.pending,
    );
  }

  @override
  Future<void> refundPayment(String paymentId, double amount) async {
    await remoteDataSource.refundPayment(paymentId, amount);
  }

  @override
  Future<String> initiateMobileMoneyPayment({
    required String phone,
    required double amount,
    required String description,
  }) async {
    final response = await remoteDataSource.initiateMobileMoneyPayment(
      phone: phone,
      amount: amount,
      description: description,
    );
    return response['payment_id'];
  }

  @override
  Future<String> initiateCashPayment({
    required double amount,
    required String bookingId,
  }) async {
    return 'CASH-$bookingId';
  }
}