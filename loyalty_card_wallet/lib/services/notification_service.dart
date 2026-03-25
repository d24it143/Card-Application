import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    const defaultSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );

    // Request permissions for Android 13+ and iOS
    await _notificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();

    await _notificationsPlugin.initialize(settings: defaultSettings);
  }

  static Future<void> scheduleExpiryNotification(
      String cardName, DateTime expiryDate) async {
    // Basic mock logic: schedule a notification 1 day before expiry
    // Since this is a prototype, we just show a notification immediately
    // simulating an alert was triggered.
    const details = NotificationDetails(
      android: AndroidNotificationDetails('expiry_channel', 'Expiry Alerts',
          importance: Importance.max, priority: Priority.high),
      iOS: DarwinNotificationDetails(),
    );

    await _notificationsPlugin.show(
      id: 0,
      title: 'Card Expiring Soon',
      body: 'Your $cardName card expires on ${expiryDate.toLocal().toString().split(' ')[0]}.',
      notificationDetails: details,
    );
  }
}
