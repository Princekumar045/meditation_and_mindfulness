import 'dart:async';
import 'package:flutter/material.dart';

/// Service to detect and monitor network connectivity
class ConnectivityService extends ChangeNotifier {
  static final ConnectivityService _instance = ConnectivityService._internal();
  factory ConnectivityService() => _instance;
  ConnectivityService._internal();

  bool _isOnline = true;
  bool get isOnline => _isOnline;
  bool get isOffline => !_isOnline;

  /// Initialize connectivity monitoring
  /// Note: For a real implementation, you would use the connectivity_plus package
  /// This is a simplified version that assumes online by default
  Future<void> initialize() async {
    // In a production app, you would:
    // 1. Add connectivity_plus package to pubspec.yaml
    // 2. Check initial connectivity status
    // 3. Listen to connectivity changes
    // 4. Optionally ping a server to verify actual internet access
    
    _isOnline = true;
    notifyListeners();
  }

  /// Manually set online/offline status (for testing)
  void setOnlineStatus(bool online) {
    if (_isOnline != online) {
      _isOnline = online;
      notifyListeners();
    }
  }

  /// Check if device has internet connectivity
  /// This is a placeholder - in production, use connectivity_plus package
  Future<bool> checkConnectivity() async {
    // In production, this would actually check network status
    // For now, returns current status
    return _isOnline;
  }

  /// Show a snackbar when offline
  static void showOfflineMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: const [
            Icon(Icons.cloud_off, color: Colors.white),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'You\'re offline. Some features may be limited.',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
        backgroundColor: Colors.orange.shade700,
        duration: const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Show a snackbar when back online
  static void showOnlineMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: const [
            Icon(Icons.cloud_done, color: Colors.white),
            SizedBox(width: 12),
            Text(
              'You\'re back online!',
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
