import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  // Initialize the notification service
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Initialize timezone
    tz.initializeTimeZones();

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

    _isInitialized = true;
  }

  // Handle notification tap
  void _onNotificationTapped(NotificationResponse response) {
    debugPrint('Notification tapped: ${response.payload}');
    // You can navigate to specific screens based on payload
  }

  // Request permissions (especially for iOS)
  Future<bool> requestPermissions() async {
    try {
      final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();

      if (androidPlugin != null) {
        try {
          final granted = await androidPlugin.requestNotificationsPermission();
          debugPrint('📱 Android notification permission: ${granted ?? false}');
        } catch (e) {
          debugPrint('⚠️ Android notification permission error (safe to ignore): $e');
          // On emulator, this can fail safely - notifications still work
        }
      }

      if (iosPlugin != null) {
        try {
          final granted = await iosPlugin.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );
          debugPrint('🍎 iOS notification permission: ${granted ?? false}');
        } catch (e) {
          debugPrint('⚠️ iOS notification permission error: $e');
        }
      }

      return true;
    } catch (e) {
      debugPrint('⚠️ Permission request error (safe to ignore on emulator): $e');
      return false;
    }
  }

  // Show an immediate notification
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'meditation_channel',
      'Meditation Reminders',
      channelDescription: 'Daily meditation and mindfulness reminders',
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

    await _notifications.show(id, title, body, details, payload: payload);
  }

  // Schedule a daily notification at a specific time
  Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
    String? payload,
  }) async {
    final now = DateTime.now();
    var scheduledDate = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    // If the time has passed today, schedule for tomorrow
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }

    final tzScheduledDate = tz.TZDateTime.from(scheduledDate, tz.local);

    const androidDetails = AndroidNotificationDetails(
      'meditation_channel',
      'Meditation Reminders',
      channelDescription: 'Daily meditation and mindfulness reminders',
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

    await _notifications.zonedSchedule(
      id,
      title,
      body,
      tzScheduledDate,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
      payload: payload,
    );

    // Save reminder status
    await _saveReminderStatus(id, true, time);
  }

  // Cancel a specific notification
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
    await _saveReminderStatus(id, false, null);
  }

  // Cancel all notifications
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  // Get all pending notifications
  Future<List<PendingNotificationRequest>> getPendingNotifications() async {
    return await _notifications.pendingNotificationRequests();
  }

  // Check if reminder is enabled
  Future<bool> isReminderEnabled(int id) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('reminder_$id') ?? false;
  }

  // Get reminder time
  Future<TimeOfDay?> getReminderTime(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final hour = prefs.getInt('reminder_${id}_hour');
    final minute = prefs.getInt('reminder_${id}_minute');
    if (hour != null && minute != null) {
      return TimeOfDay(hour: hour, minute: minute);
    }
    return null;
  }

  // Save reminder status
  Future<void> _saveReminderStatus(int id, bool enabled, TimeOfDay? time) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('reminder_$id', enabled);
    if (time != null) {
      await prefs.setInt('reminder_${id}_hour', time.hour);
      await prefs.setInt('reminder_${id}_minute', time.minute);
    } else {
      await prefs.remove('reminder_${id}_hour');
      await prefs.remove('reminder_${id}_minute');
    }
  }

  // Predefined reminder presets
  static const List<Map<String, dynamic>> reminderPresets = [
    {
      'id': 1,
      'title': '🌅 Morning Meditation',
      'body': 'Start your day with mindfulness. Take 10 minutes to meditate.',
      'defaultTime': TimeOfDay(hour: 7, minute: 0),
    },
    {
      'id': 2,
      'title': '☀️ Midday Break',
      'body': 'Time for a mindful break. Breathe and reset.',
      'defaultTime': TimeOfDay(hour: 12, minute: 0),
    },
    {
      'id': 3,
      'title': '🌙 Evening Relaxation',
      'body': 'Wind down with a calming meditation session.',
      'defaultTime': TimeOfDay(hour: 20, minute: 0),
    },
    {
      'id': 4,
      'title': '😴 Bedtime Ritual',
      'body': 'Prepare for restful sleep with meditation.',
      'defaultTime': TimeOfDay(hour: 21, minute: 30),
    },
  ];
}
