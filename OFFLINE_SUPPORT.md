# Offline Support Documentation

## Overview
The meditation and mindfulness app now includes comprehensive offline support, allowing users to track their meditation and yoga sessions without an internet connection.

## Features Implemented

### 1. **Offline Data Storage** (`offline_storage_service.dart`)
- **Local Database**: Uses Hive for fast, efficient local storage
- **Session Tracking**:
  - Meditation sessions (duration, timestamp, type)
  - Yoga sessions (pose name, duration, timestamp)
  - Journal entries (content, timestamp, mood)
  - User statistics (total minutes, streak, sessions)

#### Key Methods:
```dart
// Save meditation session
await OfflineStorageService.saveMeditationSession(
  durationMinutes: 15,
  timestamp: DateTime.now(),
  sessionType: 'Morning Calm',
);

// Get meditation streak
final streak = await OfflineStorageService.getMeditationStreak();

// Get total minutes
final minutes = await OfflineStorageService.getTotalMeditationMinutes();

// Export all data for backup
final data = await OfflineStorageService.exportData();
```

### 2. **Connectivity Service** (`connectivity_service.dart`)
- Monitors network connectivity status
- Provides visual indicators when offline
- Can be extended with `connectivity_plus` package for real connectivity monitoring

#### Usage:
```dart
// Check if online
final isOnline = ConnectivityService().isOnline;

// Show offline message
ConnectivityService.showOfflineMessage(context);
```

### 3. **Visual Indicators** (`offline_banner.dart`)
- **OfflineBanner**: Full-width banner at top of screens when offline
- **OfflineIndicator**: Compact badge for AppBar actions
- Automatically updates based on connectivity status

### 4. **Screen Integration**
All major screens now include offline support:

#### Meditation Screen
- ✅ Saves completed sessions locally
- ✅ Displays offline indicator
- ✅ Works entirely offline (audio files are local assets)

#### Yoga Screens
- ✅ Saves completed yoga sessions
- ✅ Tracks poses and duration
- ✅ Offline indicators in AppBar

#### Home Screen
- ✅ Displays real-time statistics from offline storage
- ✅ Shows current streak
- ✅ Displays total meditation minutes
- ✅ Offline banner notification

## Data Persistence

### What's Stored Offline:
1. **User Profile Data** (via SharedPreferences)
   - Name
   - Email
   - Onboarding status

2. **Session History** (via Hive)
   - All meditation sessions with timestamps
   - All yoga sessions with pose details
   - Journal entries
   - Calculated statistics

3. **App Settings**
   - Notification preferences
   - Reminder times
   - User preferences

### What Works Offline:
- ✅ Complete meditation sessions
- ✅ Complete yoga sessions
- ✅ View session history
- ✅ View statistics and streaks
- ✅ Write journal entries (when implemented)
- ✅ Receive local notifications
- ✅ Browse all app content

### What Requires Internet:
- Google Sign-In authentication (initial setup)
- Cloud sync (if implemented)
- Social features (if implemented)

## Statistics Tracking

### Meditation Streak Calculation
The app calculates consecutive days of practice:
- Checks for sessions on each day going back from today
- Accounts for "today" even if no session yet
- Maximum lookback of 365 days
- Updates in real-time after session completion

### Data Integrity
- All timestamps stored in ISO 8601 format
- Sessions are immutable once saved
- Export functionality for backup
- Clear data option for privacy

## Technical Details

### Dependencies Used:
```yaml
dependencies:
  hive: ^2.2.3              # Local database
  hive_flutter: ^1.1.0      # Flutter integration
  shared_preferences: ^2.2.2 # Simple key-value storage
```

### Initialization
In `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize offline storage
  await OfflineStorageService.initialize();
  
  // Initialize connectivity monitoring
  await ConnectivityService().initialize();
  
  runApp(const MindEaseApp());
}
```

## Future Enhancements

### Recommended Additions:
1. **Cloud Sync**
   - Sync local data to Firebase/backend when online
   - Conflict resolution for multi-device usage
   - Background sync

2. **Enhanced Connectivity**
   - Add `connectivity_plus` package
   - Real-time network status monitoring
   - Retry mechanisms for failed uploads

3. **Data Management**
   - Data compression for large histories
   - Automatic old data cleanup
   - More detailed analytics

4. **Export/Import**
   - Export to JSON/CSV
   - Import from backup
   - Share statistics

## Testing Offline Mode

### Manual Testing:
1. Enable airplane mode on device
2. Open the app
3. Complete a meditation or yoga session
4. Verify session is saved
5. Check home screen statistics update
6. Disable airplane mode
7. Verify offline indicator disappears

### Developer Testing:
```dart
// Manually set offline status for testing
ConnectivityService().setOnlineStatus(false);
```

## Best Practices

1. **Always await storage operations**:
   ```dart
   await OfflineStorageService.saveMeditationSession(...);
   ```

2. **Handle errors gracefully**:
   ```dart
   try {
     final sessions = await OfflineStorageService.getMeditationSessions();
   } catch (e) {
     print('Error loading sessions: $e');
   }
   ```

3. **Update UI after data changes**:
   ```dart
   setState(() {
     _loadStats(); // Refresh statistics
   });
   ```

4. **Initialize services before use**:
   - Services are initialized in `main()` before app starts
   - Check `isInitialized` if needed

## Privacy & Data

- All data stored locally on device
- No automatic cloud uploads
- User controls their data
- Clear data option available
- No tracking without consent

## Support

For issues or questions about offline support:
1. Check initialization in `main.dart`
2. Verify Hive boxes are opened
3. Check file permissions
4. Review console for errors
5. Test with airplane mode

---

**Note**: Audio files must be declared in `pubspec.yaml` under assets to work offline. All meditation and yoga audio files are bundled with the app as local assets.
