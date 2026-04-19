import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String id;
  final String conversationId;
  final String senderId;
  final String senderName;
  final String? senderPhotoUrl;
  final String receiverId;
  final String content;
  final String? imageUrl;
  final DateTime createdAt;
  final bool isRead;

  const Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.senderName,
    this.senderPhotoUrl,
    required this.receiverId,
    required this.content,
    this.imageUrl,
    required this.createdAt,
    this.isRead = false,
  });

  Message copyWith({
    String? id,
    String? conversationId,
    String? senderId,
    String? senderName,
    String? senderPhotoUrl,
    String? receiverId,
    String? content,
    String? imageUrl,
    DateTime? createdAt,
    bool? isRead,
  }) {
    return Message(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      senderPhotoUrl: senderPhotoUrl ?? this.senderPhotoUrl,
      receiverId: receiverId ?? this.receiverId,
      content: content ?? this.content,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      isRead: isRead ?? this.isRead,
    );
  }

  @override
  List<Object?> get props => [
        id,
        conversationId,
        senderId,
        senderName,
        senderPhotoUrl,
        receiverId,
        content,
        imageUrl,
        createdAt,
        isRead,
      ];
}

class Conversation extends Equatable {
  final String id;
  final String lastMessage;
  final DateTime lastMessageAt;
  final String otherUserId;
  final String otherUserName;
  final String? otherUserPhotoUrl;
  final int unreadCount;
  final String? announcementId;
  final String? announcementTitle;

  const Conversation({
    required this.id,
    required this.lastMessage,
    required this.lastMessageAt,
    required this.otherUserId,
    required this.otherUserName,
    this.otherUserPhotoUrl,
    this.unreadCount = 0,
    this.announcementId,
    this.announcementTitle,
  });

  Conversation copyWith({
    String? id,
    String? lastMessage,
    DateTime? lastMessageAt,
    String? otherUserId,
    String? otherUserName,
    String? otherUserPhotoUrl,
    int? unreadCount,
    String? announcementId,
    String? announcementTitle,
  }) {
    return Conversation(
      id: id ?? this.id,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      otherUserId: otherUserId ?? this.otherUserId,
      otherUserName: otherUserName ?? this.otherUserName,
      otherUserPhotoUrl: otherUserPhotoUrl ?? this.otherUserPhotoUrl,
      unreadCount: unreadCount ?? this.unreadCount,
      announcementId: announcementId ?? this.announcementId,
      announcementTitle: announcementTitle ?? this.announcementTitle,
    );
  }

  @override
  List<Object?> get props => [
        id,
        lastMessage,
        lastMessageAt,
        otherUserId,
        otherUserName,
        otherUserPhotoUrl,
        unreadCount,
        announcementId,
        announcementTitle,
      ];
}