import 'package:equatable/equatable.dart';

class Review extends Equatable {
  final String id;
  final String announcementId;
  final String bookingId;
  final String reviewerId;
  final String reviewerName;
  final String? reviewerPhotoUrl;
  final String revieweeId;
  final double rating;
  final String? comment;
  final DateTime createdAt;
  final bool isOwnerReview;

  const Review({
    required this.id,
    required this.announcementId,
    required this.bookingId,
    required this.reviewerId,
    required this.reviewerName,
    this.reviewerPhotoUrl,
    required this.revieweeId,
    required this.rating,
    this.comment,
    required this.createdAt,
    this.isOwnerReview = false,
  });

  @override
  List<Object?> get props => [
        id,
        announcementId,
        bookingId,
        reviewerId,
        reviewerName,
        reviewerPhotoUrl,
        revieweeId,
        rating,
        comment,
        createdAt,
        isOwnerReview,
      ];
}

class Favorite extends Equatable {
  final String id;
  final String userId;
  final String announcementId;
  final DateTime createdAt;

  const Favorite({
    required this.id,
    required this.userId,
    required this.announcementId,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, userId, announcementId, createdAt];
}