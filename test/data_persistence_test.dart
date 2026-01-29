import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:meditation_and_mindfulness/services/offline_storage_service.dart';

void main() {
  setUpAll(() async {
    // Initialize Hive for testing
    await Hive.initFlutter();
    await OfflineStorageService.initialize();
  });

  tearDown(() async {
    // Clear all data after each test
    await OfflineStorageService.clearAllData();
  });

  group('Meditation Session Persistence', () {
    test('Save and retrieve meditation session', () async {
      // Save a meditation session
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: DateTime.now(),
        sessionType: 'Morning Calm',
      );

      // Retrieve and verify
      final sessions = await OfflineStorageService.getMeditationSessions();
      expect(sessions.length, 1);
      expect(sessions[0]['duration'], 10);
      expect(sessions[0]['type'], 'Morning Calm');
    });

    test('Calculate total meditation minutes', () async {
      // Save multiple sessions
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 15,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 20,
        timestamp: DateTime.now(),
      );

      // Verify total
      final totalMinutes = await OfflineStorageService.getTotalMeditationMinutes();
      expect(totalMinutes, 45);
    });

    test('Calculate meditation streak', () async {
      // Save sessions for consecutive days
      final today = DateTime.now();
      final yesterday = today.subtract(const Duration(days: 1));
      final twoDaysAgo = today.subtract(const Duration(days: 2));

      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: today,
      );
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: yesterday,
      );
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: twoDaysAgo,
      );

      // Verify streak
      final streak = await OfflineStorageService.getMeditationStreak();
      expect(streak >= 2, true); // At least 2 consecutive days
    });

    test('Get meditation sessions for specific date', () async {
      final today = DateTime.now();
      final yesterday = today.subtract(const Duration(days: 1));

      // Save sessions for different days
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: today,
      );
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 15,
        timestamp: yesterday,
      );

      // Get today's sessions
      final todaySessions = await OfflineStorageService.getMeditationSessionsForDate(today);
      expect(todaySessions.length, 1);
      expect(todaySessions[0]['duration'], 10);

      // Get yesterday's sessions
      final yesterdaySessions = await OfflineStorageService.getMeditationSessionsForDate(yesterday);
      expect(yesterdaySessions.length, 1);
      expect(yesterdaySessions[0]['duration'], 15);
    });
  });

  group('Yoga Session Persistence', () {
    test('Save and retrieve yoga session', () async {
      // Save a yoga session
      await OfflineStorageService.saveYogaSession(
        poseName: 'Cat-Cow Flow',
        durationSeconds: 600,
        timestamp: DateTime.now(),
      );

      // Retrieve and verify
      final sessions = await OfflineStorageService.getYogaSessions();
      expect(sessions.length, 1);
      expect(sessions[0]['pose'], 'Cat-Cow Flow');
      expect(sessions[0]['duration'], 600);
    });

    test('Count total yoga sessions', () async {
      // Save multiple yoga sessions
      await OfflineStorageService.saveYogaSession(
        poseName: 'Morning Flow',
        durationSeconds: 300,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveYogaSession(
        poseName: 'Evening Stretch',
        durationSeconds: 450,
        timestamp: DateTime.now(),
      );

      // Verify count
      final count = await OfflineStorageService.getTotalYogaSessions();
      expect(count, 2);
    });
  });

  group('Journal Entry Persistence', () {
    test('Save and retrieve journal entry', () async {
      // Save a journal entry
      await OfflineStorageService.saveJournalEntry(
        content: 'Today was a great day for mindfulness practice.',
        timestamp: DateTime.now(),
        mood: 'Calm',
      );

      // Retrieve and verify
      final entries = await OfflineStorageService.getJournalEntries();
      expect(entries.length, 1);
      expect(entries[0]['content'], 'Today was a great day for mindfulness practice.');
      expect(entries[0]['mood'], 'Calm');
    });

    test('Journal entries are sorted by timestamp (newest first)', () async {
      final now = DateTime.now();
      final later = now.add(const Duration(hours: 1));
      final earlier = now.subtract(const Duration(hours: 1));

      // Save entries in random order
      await OfflineStorageService.saveJournalEntry(
        content: 'Entry 1',
        timestamp: now,
        mood: 'Happy',
      );
      await OfflineStorageService.saveJournalEntry(
        content: 'Entry 3 (newest)',
        timestamp: later,
        mood: 'Grateful',
      );
      await OfflineStorageService.saveJournalEntry(
        content: 'Entry 2 (oldest)',
        timestamp: earlier,
        mood: 'Calm',
      );

      // Verify sorting
      final entries = await OfflineStorageService.getJournalEntries();
      expect(entries.length, 3);
      expect(entries[0]['content'], 'Entry 3 (newest)'); // Newest first
      expect(entries[2]['content'], 'Entry 2 (oldest)'); // Oldest last
    });

    test('Delete journal entry', () async {
      // Save multiple entries
      await OfflineStorageService.saveJournalEntry(
        content: 'Entry 1',
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveJournalEntry(
        content: 'Entry 2',
        timestamp: DateTime.now(),
      );

      // Verify saved
      var entries = await OfflineStorageService.getJournalEntries();
      expect(entries.length, 2);

      // Delete first entry
      await OfflineStorageService.deleteJournalEntry(0);

      // Verify deletion
      entries = await OfflineStorageService.getJournalEntries();
      expect(entries.length, 1);
    });
  });

  group('User Statistics Persistence', () {
    test('Update and retrieve user stats', () async {
      // Update stats
      await OfflineStorageService.updateStats(
        totalMinutes: 100,
        currentStreak: 5,
        totalSessions: 10,
      );

      // Retrieve and verify
      final stats = await OfflineStorageService.getStats();
      expect(stats['totalMinutes'], 100);
      expect(stats['currentStreak'], 5);
      expect(stats['totalSessions'], 10);
      expect(stats['lastUpdated'] != null, true);
    });

    test('Stats default to zero if not set', () async {
      // Get stats without setting them
      final stats = await OfflineStorageService.getStats();
      expect(stats['totalMinutes'], 0);
      expect(stats['currentStreak'], 0);
      expect(stats['totalSessions'], 0);
    });
  });

  group('Data Export and Clear', () {
    test('Export all data', () async {
      // Save various data
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveYogaSession(
        poseName: 'Test',
        durationSeconds: 300,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveJournalEntry(
        content: 'Test entry',
        timestamp: DateTime.now(),
      );

      // Export
      final exportedData = await OfflineStorageService.exportData();
      
      // Verify all data is included
      expect(exportedData['meditationSessions'].length, 1);
      expect(exportedData['yogaSessions'].length, 1);
      expect(exportedData['journalEntries'].length, 1);
      expect(exportedData['exportDate'] != null, true);
    });

    test('Clear all data', () async {
      // Save some data
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: 10,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveYogaSession(
        poseName: 'Test',
        durationSeconds: 300,
        timestamp: DateTime.now(),
      );
      await OfflineStorageService.saveJournalEntry(
        content: 'Test entry',
        timestamp: DateTime.now(),
      );

      // Clear all
      await OfflineStorageService.clearAllData();

      // Verify everything is cleared
      final meditation = await OfflineStorageService.getMeditationSessions();
      final yoga = await OfflineStorageService.getYogaSessions();
      final journal = await OfflineStorageService.getJournalEntries();
      
      expect(meditation.length, 0);
      expect(yoga.length, 0);
      expect(journal.length, 0);
    });
  });

  group('Service Initialization', () {
    test('Service is initialized correctly', () {
      expect(OfflineStorageService.isInitialized, true);
    });

    test('Multiple initialization calls are safe', () async {
      // Call initialize again
      await OfflineStorageService.initialize();
      expect(OfflineStorageService.isInitialized, true);
    });
  });
}
