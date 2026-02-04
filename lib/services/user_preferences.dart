<<<<<<< HEAD
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Unified User Preferences Service
/// Simple singleton that can be accessed anywhere in the app
/// Just use: UserPreferences.instance
class UserPreferences extends ChangeNotifier {
  // Singleton instance for easy access
  static final UserPreferences instance = UserPreferences._internal();
  factory UserPreferences() => instance;
  UserPreferences._internal();

  // Keys for SharedPreferences
  static const String _keyUserName = 'user_name';
  static const String _keyUserEmail = 'user_email';
  static const String _keyOnboardingComplete = 'onboarding_complete';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyNotificationsEnabled = 'notifications_enabled';
  static const String _keyDailyGoalMinutes = 'daily_goal_minutes';

  // Cached values for instant access
  String _userName = 'User';
  String _userEmail = '';
  bool _onboardingComplete = false;
  String _themeMode = 'system';
  bool _notificationsEnabled = true;
  int _dailyGoalMinutes = 10;

  // Easy getters (no async needed!)
  String get userName => _userName;
  String get userEmail => _userEmail;
  bool get isOnboardingComplete => _onboardingComplete;
  String get themeMode => _themeMode;
  bool get notificationsEnabled => _notificationsEnabled;
  int get dailyGoalMinutes => _dailyGoalMinutes;

  /// Initialize - call once at app startup
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_keyUserName) ?? 'User';
    _userEmail = prefs.getString(_keyUserEmail) ?? '';
    _onboardingComplete = prefs.getBool(_keyOnboardingComplete) ?? false;
    _themeMode = prefs.getString(_keyThemeMode) ?? 'system';
    _notificationsEnabled = prefs.getBool(_keyNotificationsEnabled) ?? true;
    _dailyGoalMinutes = prefs.getInt(_keyDailyGoalMinutes) ?? 10;
    notifyListeners();
  }

  /// Set user name
  Future<void> setUserName(String name) async {
    _userName = name;
    notifyListeners();
=======
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {
  static const String _keyUserName = 'user_name';
  static const String _keyUserEmail = 'user_email';
  static const String _keyOnboardingComplete = 'onboarding_complete';

  // Get user name
  static Future<String> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName) ?? 'User';
  }

  // Set user name
  static Future<void> setUserName(String name) async {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, name);
  }

<<<<<<< HEAD
  /// Set user email
  Future<void> setUserEmail(String email) async {
    _userEmail = email;
    notifyListeners();
=======
  // Get user email
  static Future<String> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail) ?? '';
  }

  // Set user email
  static Future<void> setUserEmail(String email) async {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserEmail, email);
  }

<<<<<<< HEAD
  /// Mark onboarding as complete
  Future<void> setOnboardingComplete(bool complete) async {
    _onboardingComplete = complete;
    notifyListeners();
=======
  // Check if onboarding is complete
  static Future<bool> isOnboardingComplete() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingComplete) ?? false;
  }

  // Mark onboarding as complete
  static Future<void> setOnboardingComplete(bool complete) async {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingComplete, complete);
  }

<<<<<<< HEAD
  /// Set theme mode (light, dark, system)
  Future<void> setThemeMode(String mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyThemeMode, mode);
  }

  /// Set notifications enabled
  Future<void> setNotificationsEnabled(bool enabled) async {
    _notificationsEnabled = enabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyNotificationsEnabled, enabled);
  }

  /// Set daily goal in minutes
  Future<void> setDailyGoalMinutes(int minutes) async {
    _dailyGoalMinutes = minutes;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyDailyGoalMinutes, minutes);
  }

  /// Clear all preferences (for logout)
  Future<void> clearAll() async {
    _userName = 'User';
    _userEmail = '';
    _onboardingComplete = false;
    _themeMode = 'system';
    _notificationsEnabled = true;
    _dailyGoalMinutes = 10;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // Legacy static methods for backward compatibility
  static Future<String> getUserName() => Future.value(instance._userName);
  static Future<String> getUserEmail() => Future.value(instance._userEmail);
  static Future<bool> getIsOnboardingComplete() =>
      Future.value(instance._onboardingComplete);
=======
  // Clear all preferences (for logout)
  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
}
