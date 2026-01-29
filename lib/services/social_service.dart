import 'package:flutter/foundation.dart';
import 'offline_storage_service.dart';
import 'user_preferences.dart';

/// Model for user profile
class UserProfile {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final int totalMinutes;
  final int currentStreak;
  final int totalSessions;
  final int level;
  final List<String> achievements;

  UserProfile({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.totalMinutes,
    required this.currentStreak,
    required this.totalSessions,
    required this.level,
    this.achievements = const [],
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] ?? '',
      name: json['name'] ?? 'User',
      email: json['email'] ?? '',
      avatarUrl: json['avatarUrl'],
      totalMinutes: json['totalMinutes'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      totalSessions: json['totalSessions'] ?? 0,
      level: json['level'] ?? 1,
      achievements: (json['achievements'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'avatarUrl': avatarUrl,
      'totalMinutes': totalMinutes,
      'currentStreak': currentStreak,
      'totalSessions': totalSessions,
      'level': level,
      'achievements': achievements,
    };
  }

  int get experiencePoints => (totalMinutes * 10) + (totalSessions * 50);
}

/// Model for friend
class Friend {
  final String id;
  final String name;
  final String? avatarUrl;
  final int totalMinutes;
  final int currentStreak;
  final bool isOnline;
  final DateTime? lastActive;

  Friend({
    required this.id,
    required this.name,
    this.avatarUrl,
    required this.totalMinutes,
    required this.currentStreak,
    this.isOnline = false,
    this.lastActive,
  });

  factory Friend.fromJson(Map<String, dynamic> json) {
    return Friend(
      id: json['id'] ?? '',
      name: json['name'] ?? 'User',
      avatarUrl: json['avatarUrl'],
      totalMinutes: json['totalMinutes'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      isOnline: json['isOnline'] ?? false,
      lastActive: json['lastActive'] != null
          ? DateTime.parse(json['lastActive'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'avatarUrl': avatarUrl,
      'totalMinutes': totalMinutes,
      'currentStreak': currentStreak,
      'isOnline': isOnline,
      'lastActive': lastActive?.toIso8601String(),
    };
  }
}

/// Model for leaderboard entry
class LeaderboardEntry {
  final String userId;
  final String name;
  final String? avatarUrl;
  final int totalMinutes;
  final int rank;
  final int level;

  LeaderboardEntry({
    required this.userId,
    required this.name,
    this.avatarUrl,
    required this.totalMinutes,
    required this.rank,
    required this.level,
  });

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) {
    return LeaderboardEntry(
      userId: json['userId'] ?? '',
      name: json['name'] ?? 'User',
      avatarUrl: json['avatarUrl'],
      totalMinutes: json['totalMinutes'] ?? 0,
      rank: json['rank'] ?? 0,
      level: json['level'] ?? 1,
    );
  }
}

/// Social Service for managing friends, leaderboards, and community features
class SocialService extends ChangeNotifier {
  static final SocialService _instance = SocialService._internal();
  factory SocialService() => _instance;
  SocialService._internal();

  List<Friend> _friends = [];
  List<LeaderboardEntry> _leaderboard = [];
  bool _isLoading = false;

  List<Friend> get friends => _friends;
  List<LeaderboardEntry> get leaderboard => _leaderboard;
  bool get isLoading => _isLoading;

  /// Initialize social service
  Future<void> initialize() async {
    debugPrint('🌐 Initializing SocialService...');
    await _loadRealData();
    debugPrint('✅ SocialService initialized');
  }

  /// Load real user data from storage
  Future<void> _loadRealData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Get real data from storage
      final totalMeditationMinutes = await OfflineStorageService.getTotalMeditationMinutes();
      final currentStreak = await OfflineStorageService.getMeditationStreak();
      final meditationSessions = await OfflineStorageService.getMeditationSessions();
      final yogaSessions = await OfflineStorageService.getYogaSessions();
      final totalSessions = meditationSessions.length + yogaSessions.length;
      
      // Get user info
      final userName = await UserPreferences.getUserName();
      
      // Calculate level based on total minutes
      final level = calculateLevel(totalMeditationMinutes);
      
      debugPrint('📊 Real User Stats:');
      debugPrint('  Total Minutes: $totalMeditationMinutes');
      debugPrint('  Current Streak: $currentStreak');
      debugPrint('  Total Sessions: $totalSessions');
      debugPrint('  Level: $level');
      debugPrint('  Name: $userName');

      // No mock friends - real friend system would need a backend
      _friends = [];
      
      // Create leaderboard with only current user's real data
      _leaderboard = [
        LeaderboardEntry(
          userId: 'current',
          name: userName,
          avatarUrl: null,
          totalMinutes: totalMeditationMinutes,
          rank: 1, // User is rank 1 in their personal leaderboard
          level: level,
        ),
      ];

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      debugPrint('❌ Error loading real data: $e');
      _friends = [];
      _leaderboard = [];
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Refresh social data
  Future<void> refresh() async {
    await _loadRealData();
  }

  /// Add a new friend
  Future<bool> addFriend(String userId) async {
    debugPrint('👥 Adding friend: $userId');
    await Future.delayed(const Duration(milliseconds: 500));

    // Mock implementation
    final newFriend = Friend(
      id: userId,
      name: 'New Friend',
      totalMinutes: 500,
      currentStreak: 3,
      isOnline: false,
    );

    _friends.add(newFriend);
    notifyListeners();

    debugPrint('✅ Friend added successfully');
    return true;
  }

  /// Remove a friend
  Future<bool> removeFriend(String userId) async {
    debugPrint('👥 Removing friend: $userId');
    await Future.delayed(const Duration(milliseconds: 500));

    _friends.removeWhere((friend) => friend.id == userId);
    notifyListeners();

    debugPrint('✅ Friend removed successfully');
    return true;
  }

  /// Get current user's rank
  int getCurrentUserRank() {
    final currentUser =
        _leaderboard.firstWhere((entry) => entry.userId == 'current',
            orElse: () => LeaderboardEntry(
                  userId: 'current',
                  name: 'You',
                  totalMinutes: 0,
                  rank: 999,
                  level: 1,
                ));
    return currentUser.rank;
  }

  /// Calculate level from total minutes
  int calculateLevel(int totalMinutes) {
    return (totalMinutes / 500).floor() + 1;
  }

  /// Get achievement badges
  List<String> getAchievements(int totalMinutes, int currentStreak) {
    List<String> achievements = [];

    if (totalMinutes >= 100) achievements.add('First Steps');
    if (totalMinutes >= 500) achievements.add('Committed');
    if (totalMinutes >= 1000) achievements.add('Dedicated');
    if (totalMinutes >= 2500) achievements.add('Master');
    if (totalMinutes >= 5000) achievements.add('Zen Master');

    if (currentStreak >= 3) achievements.add('3-Day Streak');
    if (currentStreak >= 7) achievements.add('Week Warrior');
    if (currentStreak >= 30) achievements.add('Monthly Champion');

    return achievements;
  }
}
