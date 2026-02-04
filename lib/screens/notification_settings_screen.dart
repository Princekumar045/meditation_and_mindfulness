import 'package:flutter/material.dart';
import '../services/notification_service.dart';
<<<<<<< HEAD
import '../utils/time_formatter.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  final _notificationService = NotificationService();
  final Map<int, bool> _enabledReminders = {};
  final Map<int, TimeOfDay> _reminderTimes = {};
  bool _isLoading = true;
<<<<<<< HEAD
  bool _notificationsEnabled = false;
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
<<<<<<< HEAD
    // Check if notifications are enabled
    _notificationsEnabled =
        await _notificationService.areNotificationsEnabled();

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    for (var preset in NotificationService.reminderPresets) {
      final id = preset['id'] as int;
      final enabled = await _notificationService.isReminderEnabled(id);
      final time = await _notificationService.getReminderTime(id) ??
          preset['defaultTime'] as TimeOfDay;

      _enabledReminders[id] = enabled;
      _reminderTimes[id] = time;
    }
    setState(() => _isLoading = false);
  }

  Future<void> _toggleReminder(int id, bool enabled) async {
<<<<<<< HEAD
    // Check if notifications are enabled first
    if (enabled && !_notificationsEnabled) {
      final granted = await _notificationService.requestPermissions();
      if (!granted) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text('Please enable notifications in your device settings'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 4),
            ),
          );
        }
        return;
      }
      _notificationsEnabled = true;
    }

    if (enabled) {
      final preset =
          NotificationService.reminderPresets.firstWhere((p) => p['id'] == id);
      final success = await _notificationService.scheduleDailyNotification(
=======
    if (enabled) {
      final preset = NotificationService.reminderPresets
          .firstWhere((p) => p['id'] == id);
      await _notificationService.scheduleDailyNotification(
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        id: id,
        title: preset['title'] as String,
        body: preset['body'] as String,
        time: _reminderTimes[id]!,
      );

      if (mounted) {
<<<<<<< HEAD
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  '✓ Reminder set for ${TimeFormatter.format12Hour(_reminderTimes[id]!)}'),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 2),
            ),
          );
          setState(() => _enabledReminders[id] = enabled);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content:
                  Text('Failed to set reminder. Please check permissions.'),
              backgroundColor: Colors.red,
              duration: Duration(seconds: 3),
            ),
          );
        }
=======
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Reminder set for ${_formatTime(_reminderTimes[id]!)}'),
            backgroundColor: Colors.green,
          ),
        );
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      }
    } else {
      await _notificationService.cancelNotification(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
<<<<<<< HEAD
            content: Text('✓ Reminder cancelled'),
            backgroundColor: Colors.orange,
            duration: Duration(seconds: 2),
          ),
        );
        setState(() => _enabledReminders[id] = enabled);
      }
    }
=======
            content: Text('Reminder cancelled'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }

    setState(() => _enabledReminders[id] = enabled);
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }

  Future<void> _changeTime(int id) async {
    final currentTime = _reminderTimes[id]!;
    final newTime = await showTimePicker(
      context: context,
      initialTime: currentTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Colors.white,
<<<<<<< HEAD
              dialBackgroundColor:
                  Theme.of(context).colorScheme.primary.withAlpha(26),
=======
              dialBackgroundColor: Theme.of(context).colorScheme.primary.withAlpha(26),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            ),
          ),
          child: child!,
        );
      },
    );

    if (newTime != null) {
      setState(() => _reminderTimes[id] = newTime);

      // If reminder is enabled, reschedule it
      if (_enabledReminders[id] == true) {
        await _toggleReminder(id, false);
        await _toggleReminder(id, true);
      }
    }
  }

<<<<<<< HEAD
  Future<void> _testNotification() async {
    final success = await _notificationService.showNotification(
=======
  String _formatTime(TimeOfDay time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  Future<void> _testNotification() async {
    await _notificationService.showNotification(
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      id: 999,
      title: '🧘 Test Notification',
      body: 'Notifications are working! You\'re all set.',
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
<<<<<<< HEAD
        SnackBar(
          content: Text(success
              ? '✓ Test notification sent!'
              : 'Failed to send notification'),
          backgroundColor: success ? Colors.green : Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _requestPermissions() async {
    final granted = await _notificationService.requestPermissions();
    setState(() => _notificationsEnabled = granted);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(granted
              ? '✓ Notification permissions granted!'
              : 'Notification permissions denied. Please enable in settings.'),
          backgroundColor: granted ? Colors.green : Colors.orange,
          duration: const Duration(seconds: 3),
=======
        const SnackBar(
          content: Text('Test notification sent!'),
          duration: Duration(seconds: 2),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Notification Settings'),
        elevation: 0,
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_active),
            onPressed: _testNotification,
            tooltip: 'Test Notification',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
<<<<<<< HEAD
                    theme.colorScheme.primary.withAlpha(235),
                    theme.colorScheme.secondary.withAlpha(15)
=======
                    theme.colorScheme.primary.withAlpha(26),
                    theme.colorScheme.surface,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
<<<<<<< HEAD
                  // Notification status banner
                  if (!_notificationsEnabled)
                    Card(
                      color: Colors.orange[50],
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(Icons.warning_amber_rounded,
                                    color: Colors.orange[700], size: 28),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    'Notifications Disabled',
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.orange[900],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Enable notifications to receive meditation reminders.',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.orange[800],
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: _requestPermissions,
                              icon: const Icon(Icons.notifications_active),
                              label: const Text('Enable Notifications'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange[700],
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                  Card(
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.info_outline,
<<<<<<< HEAD
                                  color: theme.colorScheme.primary, size: 28),
=======
                                  color: theme.colorScheme.primary),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Daily Reminders',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
<<<<<<< HEAD
                                    color: Colors.black87,
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Set up daily reminders to build a consistent meditation habit.',
                            style: theme.textTheme.bodyMedium?.copyWith(
<<<<<<< HEAD
                              color: Colors.grey[700],
                              fontWeight: FontWeight.w500,
=======
                              color: Colors.grey[600],
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ...NotificationService.reminderPresets.map((preset) {
                    final id = preset['id'] as int;
                    final title = preset['title'] as String;
                    final body = preset['body'] as String;
                    final enabled = _enabledReminders[id] ?? false;
                    final time = _reminderTimes[id]!;

                    return Card(
                      elevation: 2,
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        title: Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                          ),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Text(body),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.access_time,
                                    size: 16, color: theme.colorScheme.primary),
                                const SizedBox(width: 4),
                                Text(
<<<<<<< HEAD
                                  TimeFormatter.format12Hour(time),
=======
                                  _formatTime(time),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                  style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                if (enabled)
                                  TextButton.icon(
                                    onPressed: () => _changeTime(id),
                                    icon: const Icon(Icons.edit, size: 14),
                                    label: const Text('Change'),
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                      ),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                        trailing: Switch(
                          value: enabled,
                          onChanged: (value) => _toggleReminder(id, value),
                          activeColor: theme.colorScheme.primary,
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                  Card(
                    color: Colors.amber[50],
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(Icons.lightbulb_outline,
                              color: Colors.amber[700]),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Tip: Consistency is key! Set reminders for times when you\'re most likely to meditate.',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.amber[900],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
