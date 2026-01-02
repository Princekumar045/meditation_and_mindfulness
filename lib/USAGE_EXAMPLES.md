# UserPreferences - Easy Usage Guide

The UserPreferences service is now available across ALL screens with 3 simple methods:

## Method 1: Direct Access (Simplest - No Async!)
```dart
import 'package:meditation_and_mindfulness/services/user_preferences.dart';

// Get values instantly (no await needed!)
String userName = UserPreferences.instance.userName;
String email = UserPreferences.instance.userEmail;
bool isDone = UserPreferences.instance.isOnboardingComplete;

// Set values
await UserPreferences.instance.setUserName('John Doe');
await UserPreferences.instance.setUserEmail('john@example.com');
```

## Method 2: Using Provider (Auto-updates UI)
```dart
import 'package:provider/provider.dart';
import 'package:meditation_and_mindfulness/services/user_preferences.dart';

// In your build method:
Widget build(BuildContext context) {
  final prefs = Provider.of<UserPreferences>(context);
  
  return Text('Hello, ${prefs.userName}!'); // Updates automatically!
}
```

## Method 3: Using Consumer (Best for parts of screen)
```dart
import 'package:provider/provider.dart';
import 'package:meditation_and_mindfulness/services/user_preferences.dart';

// Only rebuilds this widget when preferences change:
Consumer<UserPreferences>(
  builder: (context, prefs, child) {
    return Text('Welcome ${prefs.userName}');
  },
)
```

## Available Properties

### Read (get instantly):
- `userName` - User's display name
- `userEmail` - User's email address
- `isOnboardingComplete` - Whether onboarding is done
- `themeMode` - Current theme (light/dark/system)
- `notificationsEnabled` - Whether notifications are on
- `dailyGoalMinutes` - Daily meditation goal

### Write (use await):
- `setUserName(String name)`
- `setUserEmail(String email)`
- `setOnboardingComplete(bool complete)`
- `setThemeMode(String mode)`
- `setNotificationsEnabled(bool enabled)`
- `setDailyGoalMinutes(int minutes)`
- `clearAll()` - Reset everything (for logout)

## Complete Example Screen

```dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_preferences.dart';

class ExampleScreen extends StatelessWidget {
  const ExampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get preferences
    final prefs = Provider.of<UserPreferences>(context);
    
    return Scaffold(
      appBar: AppBar(title: const Text('Example')),
      body: Column(
        children: [
          // Display user name (updates automatically!)
          Text('Hello, ${prefs.userName}!'),
          
          // Change user name
          ElevatedButton(
            onPressed: () async {
              await prefs.setUserName('New Name');
              // UI updates automatically!
            },
            child: const Text('Change Name'),
          ),
          
          // Toggle notifications
          SwitchListTile(
            title: const Text('Notifications'),
            value: prefs.notificationsEnabled,
            onChanged: (value) async {
              await prefs.setNotificationsEnabled(value);
            },
          ),
        ],
      ),
    );
  }
}
```

## Key Benefits

✅ **No async for reading** - Get values instantly!
✅ **Auto UI updates** - When you change a value, all screens update automatically
✅ **Available everywhere** - Use in any screen without passing parameters
✅ **Type safe** - No string keys to remember
✅ **Consistent** - Same API across all screens
✅ **Simple** - Just `UserPreferences.instance` and you're done!
