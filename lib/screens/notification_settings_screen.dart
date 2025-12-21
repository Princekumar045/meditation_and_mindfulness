import 'package:flutter/material.dart';
import '../services/notification_service.dart';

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

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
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
    if (enabled) {
      final preset = NotificationService.reminderPresets
          .firstWhere((p) => p['id'] == id);
      await _notificationService.scheduleDailyNotification(
        id: id,
        title: preset['title'] as String,
        body: preset['body'] as String,
        time: _reminderTimes[id]!,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Reminder set for ${_formatTime(_reminderTimes[id]!)}'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      await _notificationService.cancelNotification(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Reminder cancelled'),
            backgroundColor: Colors.orange,
          ),
        );
      }
    }

    setState(() => _enabledReminders[id] = enabled);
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
              dialBackgroundColor: Theme.of(context).colorScheme.primary.withAlpha(26),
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

  String _formatTime(TimeOfDay time) {
    final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  Future<void> _testNotification() async {
    await _notificationService.showNotification(
      id: 999,
      title: '🧘 Test Notification',
      body: 'Notifications are working! You\'re all set.',
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Test notification sent!'),
          duration: Duration(seconds: 2),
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
                    theme.colorScheme.primary.withAlpha(26),
                    theme.colorScheme.surface,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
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
                                  color: theme.colorScheme.primary),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Daily Reminders',
                                  style: theme.textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Set up daily reminders to build a consistent meditation habit.',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.grey[600],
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
                                  _formatTime(time),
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
