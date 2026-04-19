import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    await _requestPermissions();
    await _setupFirebaseMessaging();
  }

  Future<void> _requestPermissions() async {
    await _notifications
        .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    
    await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      sound: true,
    );
  }

  Future<void> _setupFirebaseMessaging() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);
    FirebaseMessaging.onMessage.listen(_firebaseForegroundHandler);
    
    final token = await _firebaseMessaging.getToken();
    if (token != null) {
      debugPrint('FCM Token: $token');
      await _sendTokenToServer(token);
    }
  }

  void _firebaseForegroundHandler(RemoteMessage message) {
    showNotification(
      title: message.notification?.title ?? 'LocAll',
      body: message.notification?.body ?? '',
      payload: message.data.toString(),
    );
  }

  static Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
    showNotification(
      title: message.notification?.title ?? 'LocAll',
      body: message.notification?.body ?? '',
      payload: message.data.toString(),
    );
  }

  Future<void> _sendTokenToServer(String token) async {
    // Envoyer le token au backend pour les notifications push
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Navigation basée sur le payload
    debugPrint('Notification tapped: ${response.payload}');
  }

  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'locall_notifications',
      'Notifications LocAll',
      channelDescription: 'Notifications pour l\'application LocAll',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch.remainder(100000),
      title,
      body,
      details,
      payload: payload,
    );
  }

  Future<void> showBookingNotification({
    required String bookingId,
    required String title,
    required String body,
  }) async {
    await showNotification(
      title: title,
      body: body,
      payload: 'booking:$bookingId',
    );
  }

  Future<void> showNewMessageNotification({
    required String conversationId,
    required String senderName,
    required String message,
  }) async {
    await showNotification(
      title: 'Nouveau message de $senderName',
      body: message,
      payload: 'conversation:$conversationId',
    );
  }

  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }
}