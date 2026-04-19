import 'package:equatable/equatable.dart';

enum BookingStatus { pending, confirmed, cancelled, completed, disputed }

enum PaymentStatus { pending, paid, refunded, failed }

enum PaymentMethod { mobileMoney, card, cash, transfer }

class Booking extends Equatable {
  final String id;
  final String announcementId;
  final String announcementTitle;
  final String? announcementImage;
  final String renterId;
  final String renterName;
  final String renterPhone;
  final String ownerId;
  final String ownerName;
  final String ownerPhone;
  final DateTime startDate;
  final DateTime endDate;
  final double pricePerDay;
  final int totalDays;
  final double totalPrice;
  final double caution;
  final double serviceFee;
  final double totalAmount;
  final BookingStatus status;
  final PaymentStatus paymentStatus;
  final PaymentMethod paymentMethod;
  final String? paymentReference;
  final String? message;
  final DateTime createdAt;
  final DateTime? confirmedAt;
  final DateTime? cancelledAt;
  final DateTime? completedAt;
  final Map<String, dynamic>? metadata;

  const Booking({
    required this.id,
    required this.announcementId,
    required this.announcementTitle,
    this.announcementImage,
    required this.renterId,
    required this.renterName,
    required this.renterPhone,
    required this.ownerId,
    required this.ownerName,
    required this.ownerPhone,
    required this.startDate,
    required this.endDate,
    required this.pricePerDay,
    required this.totalDays,
    required this.totalPrice,
    required this.caution,
    required this.serviceFee,
    required this.totalAmount,
    this.status = BookingStatus.pending,
    this.paymentStatus = PaymentStatus.pending,
    required this.paymentMethod,
    this.paymentReference,
    this.message,
    required this.createdAt,
    this.confirmedAt,
    this.cancelledAt,
    this.completedAt,
    this.metadata,
  });

  Booking copyWith({
    String? id,
    String? announcementId,
    String? announcementTitle,
    String? announcementImage,
    String? renterId,
    String? renterName,
    String? renterPhone,
    String? ownerId,
    String? ownerName,
    String? ownerPhone,
    DateTime? startDate,
    DateTime? endDate,
    double? pricePerDay,
    int? totalDays,
    double? totalPrice,
    double? caution,
    double? serviceFee,
    double? totalAmount,
    BookingStatus? status,
    PaymentStatus? paymentStatus,
    PaymentMethod? paymentMethod,
    String? paymentReference,
    String? message,
    DateTime? createdAt,
    DateTime? confirmedAt,
    DateTime? cancelledAt,
    DateTime? completedAt,
    Map<String, dynamic>? metadata,
  }) {
    return Booking(
      id: id ?? this.id,
      announcementId: announcementId ?? this.announcementId,
      announcementTitle: announcementTitle ?? this.announcementTitle,
      announcementImage: announcementImage ?? this.announcementImage,
      renterId: renterId ?? this.renterId,
      renterName: renterName ?? this.renterName,
      renterPhone: renterPhone ?? this.renterPhone,
      ownerId: ownerId ?? this.ownerId,
      ownerName: ownerName ?? this.ownerName,
      ownerPhone: ownerPhone ?? this.ownerPhone,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      totalDays: totalDays ?? this.totalDays,
      totalPrice: totalPrice ?? this.totalPrice,
      caution: caution ?? this.caution,
      serviceFee: serviceFee ?? this.serviceFee,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentReference: paymentReference ?? this.paymentReference,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      completedAt: completedAt ?? this.completedAt,
      metadata: metadata ?? this.metadata,
    );
  }

  String get formattedTotalAmount => '${totalAmount.toStringAsFixed(0)} FCA';

  String get statusText {
    switch (status) {
      case BookingStatus.pending:
        return 'En attente';
      case BookingStatus.confirmed:
        return 'Confirmée';
      case BookingStatus.cancelled:
        return 'Annulée';
      case BookingStatus.completed:
        return 'Terminée';
      case BookingStatus.disputed:
        return 'En litige';
    }
  }

  @override
  List<Object?> get props => [
        id,
        announcementId,
        announcementTitle,
        announcementImage,
        renterId,
        renterName,
        renterPhone,
        ownerId,
        ownerName,
        ownerPhone,
        startDate,
        endDate,
        pricePerDay,
        totalDays,
        totalPrice,
        caution,
        serviceFee,
        totalAmount,
        status,
        paymentStatus,
        paymentMethod,
        paymentReference,
        message,
        createdAt,
        confirmedAt,
        cancelledAt,
        completedAt,
        metadata,
      ];
}