import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/booking.dart';

part 'booking_model.g.dart';

@JsonSerializable()
class BookingModel {
  final String id;
  @JsonKey(name: 'announcement_id')
  final String announcementId;
  @JsonKey(name: 'announcement_title')
  final String announcementTitle;
  @JsonKey(name: 'announcement_image')
  final String? announcementImage;
  @JsonKey(name: 'renter_id')
  final String renterId;
  @JsonKey(name: 'renter_name')
  final String renterName;
  @JsonKey(name: 'renter_phone')
  final String renterPhone;
  @JsonKey(name: 'owner_id')
  final String ownerId;
  @JsonKey(name: 'owner_name')
  final String ownerName;
  @JsonKey(name: 'owner_phone')
  final String ownerPhone;
  @JsonKey(name: 'start_date')
  final String startDate;
  @JsonKey(name: 'end_date')
  final String endDate;
  @JsonKey(name: 'price_per_day')
  final double pricePerDay;
  @JsonKey(name: 'total_days')
  final int totalDays;
  @JsonKey(name: 'total_price')
  final double totalPrice;
  final double caution;
  @JsonKey(name: 'service_fee')
  final double serviceFee;
  @JsonKey(name: 'total_amount')
  final double totalAmount;
  final String status;
  @JsonKey(name: 'payment_status')
  final String paymentStatus;
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  @JsonKey(name: 'payment_reference')
  final String? paymentReference;
  final String? message;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'confirmed_at')
  final String? confirmedAt;
  @JsonKey(name: 'cancelled_at')
  final String? cancelledAt;
  @JsonKey(name: 'completed_at')
  final String? completedAt;

  BookingModel({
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
    this.status = 'pending',
    this.paymentStatus = 'pending',
    required this.paymentMethod,
    this.paymentReference,
    this.message,
    required this.createdAt,
    this.confirmedAt,
    this.cancelledAt,
    this.completedAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) =>
      _$BookingModelFromJson(json);

  Map<String, dynamic> toJson() => _$BookingModelToJson(this);

  Booking toEntity() {
    return Booking(
      id: id,
      announcementId: announcementId,
      announcementTitle: announcementTitle,
      announcementImage: announcementImage,
      renterId: renterId,
      renterName: renterName,
      renterPhone: renterPhone,
      ownerId: ownerId,
      ownerName: ownerName,
      ownerPhone: ownerPhone,
      startDate: DateTime.parse(startDate),
      endDate: DateTime.parse(endDate),
      pricePerDay: pricePerDay,
      totalDays: totalDays,
      totalPrice: totalPrice,
      caution: caution,
      serviceFee: serviceFee,
      totalAmount: totalAmount,
      status: BookingStatus.values.firstWhere(
        (e) => e.name == status,
        orElse: () => BookingStatus.pending,
      ),
      paymentStatus: PaymentStatus.values.firstWhere(
        (e) => e.name == paymentStatus,
        orElse: () => PaymentStatus.pending,
      ),
      paymentMethod: PaymentMethod.values.firstWhere(
        (e) => e.name == paymentMethod,
        orElse: () => PaymentMethod.mobileMoney,
      ),
      paymentReference: paymentReference,
      message: message,
      createdAt: DateTime.parse(createdAt),
      confirmedAt: confirmedAt != null ? DateTime.parse(confirmedAt!) : null,
      cancelledAt: cancelledAt != null ? DateTime.parse(cancelledAt!) : null,
      completedAt: completedAt != null ? DateTime.parse(completedAt!) : null,
    );
  }

  static BookingModel fromEntity(Booking entity) {
    return BookingModel(
      id: entity.id,
      announcementId: entity.announcementId,
      announcementTitle: entity.announcementTitle,
      announcementImage: entity.announcementImage,
      renterId: entity.renterId,
      renterName: entity.renterName,
      renterPhone: entity.renterPhone,
      ownerId: entity.ownerId,
      ownerName: entity.ownerName,
      ownerPhone: entity.ownerPhone,
      startDate: entity.startDate.toIso8601String(),
      endDate: entity.endDate.toIso8601String(),
      pricePerDay: entity.pricePerDay,
      totalDays: entity.totalDays,
      totalPrice: entity.totalPrice,
      caution: entity.caution,
      serviceFee: entity.serviceFee,
      totalAmount: entity.totalAmount,
      status: entity.status.name,
      paymentStatus: entity.paymentStatus.name,
      paymentMethod: entity.paymentMethod.name,
      paymentReference: entity.paymentReference,
      message: entity.message,
      createdAt: entity.createdAt.toIso8601String(),
      confirmedAt: entity.confirmedAt?.toIso8601String(),
      cancelledAt: entity.cancelledAt?.toIso8601String(),
      completedAt: entity.completedAt?.toIso8601String(),
    );
  }
}