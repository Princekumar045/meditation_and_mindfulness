<<<<<<< HEAD
import 'package:flutter/foundation.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
import 'package:hive_flutter/hive_flutter.dart';

/// Service for storing meditation and yoga session data offline
class OfflineStorageService {
  static const String _sessionBoxName = 'meditation_sessions';
  static const String _yogaBoxName = 'yoga_sessions';
  static const String _journalBoxName = 'journal_entries';
  static const String _statsBoxName = 'user_stats';

  static bool _isInitialized = false;

  /// Initialize Hive for local storage
  static Future<void> initialize() async {
    if (_isInitialized) return;
    
    await Hive.initFlutter();
    
    // Open boxes for different data types
    await Hive.openBox(_sessionBoxName);
    await Hive.openBox(_yogaBoxName);
    await Hive.openBox(_journalBoxName);
    await Hive.openBox(_statsBoxName);
    
    _isInitialized = true;
  }

  // ========== Meditation Sessions ==========

  /// Save a completed meditation session
  static Future<void> saveMeditationSession({
    required int durationMinutes,
    required DateTime timestamp,
    String? sessionType,
  }) async {
    final box = Hive.box(_sessionBoxName);
    final sessionData = {
      'duration': durationMinutes,
      'timestamp': timestamp.toIso8601String(),
      'type': sessionType ?? 'meditation',
      'completed': true,
    };
    await box.add(sessionData);
  }

  /// Get all meditation sessions
  static Future<List<Map<String, dynamic>>> getMeditationSessions() async {
    final box = Hive.box(_sessionBoxName);
    final sessions = <Map<String, dynamic>>[];
    
    for (var i = 0; i < box.length; i++) {
      final data = box.getAt(i);
      if (data is Map) {
        sessions.add(Map<String, dynamic>.from(data));
      }
    }
    
    return sessions;
  }

  /// Get meditation sessions for a specific date
  static Future<List<Map<String, dynamic>>> getMeditationSessionsForDate(
      DateTime date) async {
    final allSessions = await getMeditationSessions();
    return allSessions.where((session) {
      final timestamp = DateTime.parse(session['timestamp'] as String);
      return timestamp.year == date.year &&
          timestamp.month == date.month &&
          timestamp.day == date.day;
    }).toList();
  }

  /// Get total meditation minutes
  static Future<int> getTotalMeditationMinutes() async {
    final sessions = await getMeditationSessions();
<<<<<<< HEAD
    debugPrint('📊 Total sessions found: ${sessions.length}');
    
    int total = 0;
    for (var session in sessions) {
      final duration = session['duration'] as int? ?? 0;
      debugPrint('  Session duration: $duration minutes');
      total += duration;
    }
    
    debugPrint('📊 Total meditation minutes: $total');
    return total;
=======
    return sessions.fold<int>(
        0, (sum, session) => sum + (session['duration'] as int? ?? 0));
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }

  /// Get meditation streak (consecutive days)
  static Future<int> getMeditationStreak() async {
    final sessions = await getMeditationSessions();
    if (sessions.isEmpty) return 0;

    // Sort sessions by date (newest first)
    sessions.sort((a, b) {
      final dateA = DateTime.parse(a['timestamp'] as String);
      final dateB = DateTime.parse(b['timestamp'] as String);
      return dateB.compareTo(dateA);
    });

    var streak = 0;
    var checkDate = DateTime.now();
    
    // Normalize to start of day
    checkDate = DateTime(checkDate.year, checkDate.month, checkDate.day);

    for (var i = 0; i < 365; i++) {
      // Check last year max
      final sessionsOnDate = sessions.where((session) {
        final timestamp = DateTime.parse(session['timestamp'] as String);
        final sessionDate =
            DateTime(timestamp.year, timestamp.month, timestamp.day);
        return sessionDate == checkDate;
      });

      if (sessionsOnDate.isEmpty) {
        // If no session on current check date, streak is broken
        // unless it's today and we haven't practiced yet
        if (i == 0 && checkDate.isAfter(DateTime.now().subtract(const Duration(days: 1)))) {
          // Today - check yesterday
          checkDate = checkDate.subtract(const Duration(days: 1));
          continue;
        }
        break;
      }

      streak++;
      checkDate = checkDate.subtract(const Duration(days: 1));
    }

    return streak;
  }

  // ========== Yoga Sessions ==========

  /// Save a completed yoga session
  static Future<void> saveYogaSession({
    required String poseName,
    required int durationSeconds,
    required DateTime timestamp,
  }) async {
    final box = Hive.box(_yogaBoxName);
    final sessionData = {
      'pose': poseName,
      'duration': durationSeconds,
      'timestamp': timestamp.toIso8601String(),
      'completed': true,
    };
    await box.add(sessionData);
  }

  /// Get all yoga sessions
  static Future<List<Map<String, dynamic>>> getYogaSessions() async {
    final box = Hive.box(_yogaBoxName);
    final sessions = <Map<String, dynamic>>[];
    
    for (var i = 0; i < box.length; i++) {
      final data = box.getAt(i);
      if (data is Map) {
        sessions.add(Map<String, dynamic>.from(data));
      }
    }
    
    return sessions;
  }

  /// Get total yoga sessions count
  static Future<int> getTotalYogaSessions() async {
    final sessions = await getYogaSessions();
    return sessions.length;
  }

  // ========== Journal Entries ==========

  /// Save a journal entry
<<<<<<< HEAD
  static Future<int> saveJournalEntry({
    required String content,
    required DateTime timestamp,
    String? mood,
    List<String>? tags,
    bool? isGratitude,
=======
  static Future<void> saveJournalEntry({
    required String content,
    required DateTime timestamp,
    String? mood,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }) async {
    final box = Hive.box(_journalBoxName);
    final entryData = {
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'mood': mood,
<<<<<<< HEAD
      'tags': tags ?? [],
      'isGratitude': isGratitude ?? false,
    };
    return await box.add(entryData);
  }

  /// Update a journal entry by index
  static Future<void> updateJournalEntry({
    required int index,
    required String content,
    required DateTime timestamp,
    String? mood,
    List<String>? tags,
    bool? isGratitude,
  }) async {
    final box = Hive.box(_journalBoxName);
    final entryData = {
      'content': content,
      'timestamp': timestamp.toIso8601String(),
      'mood': mood,
      'tags': tags ?? [],
      'isGratitude': isGratitude ?? false,
    };
    await box.putAt(index, entryData);
=======
    };
    await box.add(entryData);
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }

  /// Get all journal entries
  static Future<List<Map<String, dynamic>>> getJournalEntries() async {
    final box = Hive.box(_journalBoxName);
    final entries = <Map<String, dynamic>>[];
    
    for (var i = 0; i < box.length; i++) {
      final data = box.getAt(i);
      if (data is Map) {
        entries.add(Map<String, dynamic>.from(data));
      }
    }
    
    // Sort by timestamp (newest first)
    entries.sort((a, b) {
      final dateA = DateTime.parse(a['timestamp'] as String);
      final dateB = DateTime.parse(b['timestamp'] as String);
      return dateB.compareTo(dateA);
    });
    
    return entries;
  }

<<<<<<< HEAD
  /// Get journal entries with their Hive indices
  static Future<List<Map<String, dynamic>>> getJournalEntriesWithIndex() async {
    final box = Hive.box(_journalBoxName);
    final entries = <Map<String, dynamic>>[];
    
    for (var i = 0; i < box.length; i++) {
      final data = box.getAt(i);
      if (data is Map) {
        final entry = Map<String, dynamic>.from(data);
        entry['hiveIndex'] = i; // Store the actual Hive index
        entries.add(entry);
      }
    }
    
    // Sort by timestamp (newest first)
    entries.sort((a, b) {
      final dateA = DateTime.parse(a['timestamp'] as String);
      final dateB = DateTime.parse(b['timestamp'] as String);
      return dateB.compareTo(dateA);
    });
    
    return entries;
  }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  /// Delete a journal entry by index
  static Future<void> deleteJournalEntry(int index) async {
    final box = Hive.box(_journalBoxName);
    await box.deleteAt(index);
  }

  // ========== User Statistics ==========

  /// Update user statistics
  static Future<void> updateStats({
    int? totalMinutes,
    int? currentStreak,
    int? totalSessions,
  }) async {
    final box = Hive.box(_statsBoxName);
    
    if (totalMinutes != null) {
      await box.put('totalMinutes', totalMinutes);
    }
    if (currentStreak != null) {
      await box.put('currentStreak', currentStreak);
    }
    if (totalSessions != null) {
      await box.put('totalSessions', totalSessions);
    }
    
    await box.put('lastUpdated', DateTime.now().toIso8601String());
  }

  /// Get user statistics
  static Future<Map<String, dynamic>> getStats() async {
    final box = Hive.box(_statsBoxName);
    
    return {
      'totalMinutes': box.get('totalMinutes', defaultValue: 0),
      'currentStreak': box.get('currentStreak', defaultValue: 0),
      'totalSessions': box.get('totalSessions', defaultValue: 0),
      'lastUpdated': box.get('lastUpdated'),
    };
  }

  // ========== Utility Methods ==========

  /// Clear all offline data (for testing or user logout)
  static Future<void> clearAllData() async {
    await Hive.box(_sessionBoxName).clear();
    await Hive.box(_yogaBoxName).clear();
    await Hive.box(_journalBoxName).clear();
    await Hive.box(_statsBoxName).clear();
  }

  /// Export data for backup (returns JSON-serializable map)
  static Future<Map<String, dynamic>> exportData() async {
    return {
      'meditationSessions': await getMeditationSessions(),
      'yogaSessions': await getYogaSessions(),
      'journalEntries': await getJournalEntries(),
      'stats': await getStats(),
      'exportDate': DateTime.now().toIso8601String(),
    };
  }

  /// Check if service is initialized
  static bool get isInitialized => _isInitialized;
}
