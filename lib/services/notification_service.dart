import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:shared_preferences/shared_preferences.dart';
<<<<<<< HEAD
import 'dart:io' show Platform;
import '../utils/time_formatter.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;
<<<<<<< HEAD
  bool _permissionsGranted = false;
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

  // Initialize the notification service
  Future<void> initialize() async {
    if (_isInitialized) return;

    // Initialize timezone
    tz.initializeTimeZones();

<<<<<<< HEAD
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
=======
    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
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

<<<<<<< HEAD
  // Request permissions (especially for iOS and Android 13+)
  Future<bool> requestPermissions() async {
    if (_permissionsGranted) return true;

    try {
      // Android-specific permission handling
      final androidPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidPlugin != null) {
        try {
          // Request notification permissions (Android 13+)
          final notificationPermission =
              await androidPlugin.requestNotificationsPermission();
          debugPrint(
              '📱 Android notification permission: ${notificationPermission ?? false}');

          // Request exact alarm permissions (Android 12+)
          if (Platform.isAndroid) {
            try {
              final exactAlarmPermission =
                  await androidPlugin.requestExactAlarmsPermission();
              debugPrint(
                  '⏰ Android exact alarm permission: ${exactAlarmPermission ?? false}');
            } catch (e) {
              debugPrint(
                  '⚠️ Exact alarm permission error (may not be available on this Android version): $e');
            }
          }

          _permissionsGranted = notificationPermission ?? false;
        } catch (e) {
          debugPrint(
              '⚠️ Android notification permission error (safe to ignore on older versions): $e');
          // On older Android versions or emulators, this can fail safely
          _permissionsGranted = true;
        }
      }

      // iOS-specific permission handling
      final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();

=======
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

>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      if (iosPlugin != null) {
        try {
          final granted = await iosPlugin.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );
          debugPrint('🍎 iOS notification permission: ${granted ?? false}');
<<<<<<< HEAD
          _permissionsGranted = granted ?? false;
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        } catch (e) {
          debugPrint('⚠️ iOS notification permission error: $e');
        }
      }

<<<<<<< HEAD
      // If no specific platform detected, assume permissions granted
      if (androidPlugin == null && iosPlugin == null) {
        _permissionsGranted = true;
      }

      return _permissionsGranted;
    } catch (e) {
      debugPrint('⚠️ Permission request error: $e');
      return false;
    }
  }

  // Check if notifications are enabled
  Future<bool> areNotificationsEnabled() async {
    try {
      final androidPlugin =
          _notifications.resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin>();

      if (androidPlugin != null) {
        final enabled = await androidPlugin.areNotificationsEnabled();
        return enabled ?? false;
      }

      final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();

      if (iosPlugin != null) {
        // iOS doesn't have a direct check method, so we assume enabled if requested
        return _permissionsGranted;
      }

      return _permissionsGranted;
    } catch (e) {
      debugPrint('⚠️ Error checking notification status: $e');
=======
      return true;
    } catch (e) {
      debugPrint('⚠️ Permission request error (safe to ignore on emulator): $e');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      return false;
    }
  }

  // Show an immediate notification
<<<<<<< HEAD
  Future<bool> showNotification({
=======
  Future<void> showNotification({
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
<<<<<<< HEAD
    try {
      const androidDetails = AndroidNotificationDetails(
        'meditation_channel',
        'Meditation Reminders',
        channelDescription: 'Daily meditation and mindfulness reminders',
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
        playSound: true,
        enableVibration: true,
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
      debugPrint('✅ Shown notification: $title');
      return true;
    } catch (e) {
      debugPrint('❌ Error showing notification: $e');
      return false;
    }
  }

  // Schedule a daily notification at a specific time
  Future<bool> scheduleDailyNotification({
=======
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
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    required int id,
    required String title,
    required String body,
    required TimeOfDay time,
    String? payload,
  }) async {
<<<<<<< HEAD
    try {
      // Check if permissions are granted
      if (!_permissionsGranted) {
        final granted = await requestPermissions();
        if (!granted) {
          debugPrint(
              '⚠️ Cannot schedule notification: permissions not granted');
          return false;
        }
      }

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
        playSound: true,
        enableVibration: true,
        enableLights: true,
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
        sound: 'default',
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
      debugPrint(
          '✅ Scheduled daily notification: $title at ${TimeFormatter.format12Hour(time)}');
      return true;
    } catch (e) {
      debugPrint('❌ Error scheduling notification: $e');
      return false;
    }
=======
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
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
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
<<<<<<< HEAD
  Future<void> _saveReminderStatus(
      int id, bool enabled, TimeOfDay? time) async {
=======
  Future<void> _saveReminderStatus(int id, bool enabled, TimeOfDay? time) async {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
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
