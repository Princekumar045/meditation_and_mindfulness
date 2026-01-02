import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../theme.dart';

class ShareService {
  static final ShareService _instance = ShareService._internal();
  factory ShareService() => _instance;
  ShareService._internal();

  /// Share meditation session completion
  Future<void> shareSessionCompletion({
    required int durationMinutes,
    required String sessionType,
    required BuildContext context,
  }) async {
    final text = '''
🧘‍♀️ Just completed a $durationMinutes-minute $sessionType session with MindEase! 

Finding peace, one breath at a time. 🌟

#Meditation #Mindfulness #MindEase
''';

    try {
      await Share.share(
        text,
        subject: 'My Meditation Journey',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Share achievement unlock
  Future<void> shareAchievement({
    required String achievementName,
    required String achievementDescription,
    required BuildContext context,
  }) async {
    final text = '''
🏆 Achievement Unlocked! 

$achievementName
$achievementDescription

Join me on my mindfulness journey with MindEase! 🧘‍♀️✨

#Achievement #Meditation #MindEase
''';

    try {
      await Share.share(
        text,
        subject: 'Achievement Unlocked!',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Share milestone (streak, total minutes, etc.)
  Future<void> shareMilestone({
    required String milestoneType,
    required int value,
    required BuildContext context,
  }) async {
    String emoji = '🎯';
    String message = '';

    switch (milestoneType) {
      case 'streak':
        emoji = '🔥';
        message = '$value-day meditation streak';
        break;
      case 'minutes':
        emoji = '⏱️';
        message = '$value minutes of total meditation';
        break;
      case 'sessions':
        emoji = '📊';
        message = '$value completed meditation sessions';
        break;
      case 'level':
        emoji = '⭐';
        message = 'Reached Level $value';
        break;
    }

    final text = '''
$emoji $message! 

Proud of my mindfulness journey with MindEase! 🧘‍♀️

Keep calm and meditate on. 🌟

#Meditation #Mindfulness #MindEase #$milestoneType
''';

    try {
      await Share.share(
        text,
        subject: 'My Meditation Milestone',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Share stats summary
  Future<void> shareStatsSummary({
    required int totalMinutes,
    required int currentStreak,
    required int totalSessions,
    required BuildContext context,
  }) async {
    final text = '''
📊 My MindEase Meditation Stats:

⏱️ Total Time: $totalMinutes minutes
🔥 Current Streak: $currentStreak days
📈 Sessions Completed: $totalSessions

Finding inner peace, one session at a time! 🧘‍♀️✨

#Meditation #Mindfulness #MindEase #MeditationJourney
''';

    try {
      await Share.share(
        text,
        subject: 'My Meditation Journey',
      );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error sharing: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Show share dialog with options
  void showShareDialog(BuildContext context, Map<String, dynamic> data) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Share Your Achievement',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Inspire others on their mindfulness journey',
              style: TextStyle(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            _buildShareOption(
              context: context,
              icon: Icons.share,
              title: 'Share Progress',
              subtitle: 'Share your meditation stats',
              color: primaryColor,
              onTap: () {
                Navigator.pop(context);
                shareStatsSummary(
                  totalMinutes: data['totalMinutes'] ?? 0,
                  currentStreak: data['currentStreak'] ?? 0,
                  totalSessions: data['totalSessions'] ?? 0,
                  context: context,
                );
              },
            ),
            const SizedBox(height: 12),
            _buildShareOption(
              context: context,
              icon: Icons.local_fire_department,
              title: 'Share Streak',
              subtitle: 'Show off your dedication',
              color: Colors.orange,
              onTap: () {
                Navigator.pop(context);
                shareMilestone(
                  milestoneType: 'streak',
                  value: data['currentStreak'] ?? 0,
                  context: context,
                );
              },
            ),
            const SizedBox(height: 12),
            _buildShareOption(
              context: context,
              icon: Icons.emoji_events,
              title: 'Share Achievement',
              subtitle: 'Celebrate your milestones',
              color: Colors.amber,
              onTap: () {
                Navigator.pop(context);
                if (data['achievement'] != null) {
                  shareAchievement(
                    achievementName:
                        data['achievement']['name'] ?? 'Achievement',
                    achievementDescription:
                        data['achievement']['description'] ?? '',
                    context: context,
                  );
                }
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: color.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: Colors.grey[400],
            ),
          ],
        ),
      ),
    );
  }
}
