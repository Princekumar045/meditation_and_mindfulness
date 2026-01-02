// ═══════════════════════════════════════════════════════════
// 🚀 QUICK REFERENCE - UserPreferences
// ═══════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_preferences.dart';
import '../widgets/prefs_widgets.dart';

// ═══════════════════════════════════════════════════════════
// 📖 READ VALUES (3 ways)
// ═══════════════════════════════════════════════════════════

class ReadValuesExample extends StatelessWidget {
  const ReadValuesExample({super.key});
  
  @override
  Widget build(BuildContext context) {
    // 1️⃣ Direct access (fastest, no auto-update)
    String name = UserPreferences.instance.userName;
    String email = UserPreferences.instance.userEmail;
    bool isDone = UserPreferences.instance.isOnboardingComplete;
    int goal = UserPreferences.instance.dailyGoalMinutes;
    bool notifs = UserPreferences.instance.notificationsEnabled;

    // 2️⃣ With Provider (auto-updates on change)
    final prefs = Provider.of<UserPreferences>(context);
    
    // 3️⃣ Context extension (shortest!)
    final userName = context.userName; // Super clean! ✨
    
    return Text('$name - $email - $isDone - $goal - $notifs - ${prefs.userName} - $userName');
  }
}

// ═══════════════════════════════════════════════════════════
// ✏️ WRITE VALUES (always use await)
// ═══════════════════════════════════════════════════════════

Future<void> writeValuesExample() async {
  await UserPreferences.instance.setUserName('John');
  await UserPreferences.instance.setUserEmail('john@example.com');
  await UserPreferences.instance.setOnboardingComplete(true);
  await UserPreferences.instance.setDailyGoalMinutes(15);
  await UserPreferences.instance.setNotificationsEnabled(true);
  await UserPreferences.instance.setThemeMode('dark');
  await UserPreferences.instance.clearAll(); // Reset everything
}

// ═══════════════════════════════════════════════════════════
// 🎨 HELPER WIDGETS (easiest way!)
// ═══════════════════════════════════════════════════════════

class HelperWidgetsExample extends StatelessWidget {
  const HelperWidgetsExample({super.key});
  
  @override
  Widget build(BuildContext context) {
    final prefs = Provider.of<UserPreferences>(context);
    
    return Column(
      children: [
        // Show greeting with name
        const GreetingText(), // "Good Morning, John! 👋"
        
        // Just show name
        const UserNameText(prefix: 'Welcome, '), // "Welcome, John"
        
        // Custom builder
        PrefsBuilder(
          builder: (prefs) => Text(prefs.userName),
        ),
        
        // Switch for settings
        PreferenceSwitch(
          title: 'Notifications',
          value: prefs.notificationsEnabled,
          onChanged: (val) => prefs.setNotificationsEnabled(val),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════
// 💡 COMMON PATTERNS
// ═══════════════════════════════════════════════════════════

class CommonPatternsExample extends StatelessWidget {
  const CommonPatternsExample({super.key});
  
  @override
  Widget build(BuildContext context) {
    final prefs = Provider.of<UserPreferences>(context);
    
    return Column(
      children: [
        // Pattern 1: Show user info
        Consumer<UserPreferences>(
          builder: (context, prefs, child) {
            return Text('${prefs.userName} (${prefs.userEmail})');
          },
        ),
        
        // Pattern 2: Edit with button
        ElevatedButton(
          onPressed: () async {
            await UserPreferences.instance.setUserName('New Name');
            // All screens update automatically! ✨
          },
          child: const Text('Update'),
        ),
        
        // Pattern 3: Settings toggle
        SwitchListTile(
          title: const Text('Dark Mode'),
          value: prefs.themeMode == 'dark',
          onChanged: (val) async {
            await prefs.setThemeMode(val ? 'dark' : 'light');
          },
        ),
        
        // Pattern 4: Slider for numbers
        Slider(
          value: prefs.dailyGoalMinutes.toDouble(),
          min: 5,
          max: 60,
          onChanged: (val) => prefs.setDailyGoalMinutes(val.toInt()),
        ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════════
// ✅ DO's
// ═══════════════════════════════════════════════════════════
// ✅ Use Consumer when you want auto-updates
// ✅ Use direct access for one-time reads
// ✅ Always await when setting values
// ✅ Use helper widgets for common cases
// ✅ Initialize once in main.dart (already done!)

// ═══════════════════════════════════════════════════════════
// ❌ DON'Ts
// ═══════════════════════════════════════════════════════════
// ❌ Don't store in local state variables
// ❌ Don't manually load in initState()
// ❌ Don't forget to await set methods
// ❌ Don't use SharedPreferences directly anymore
// ❌ Don't pass preferences as parameters between screens

// ═══════════════════════════════════════════════════════════
// 🎯 MOST COMMON USE CASE
// ═══════════════════════════════════════════════════════════

// In ANY screen, just do this:
class MyScreen extends StatelessWidget {
  const MyScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Show greeting - that's it!
          const GreetingText(),
          
          // Or get specific value
          PrefsBuilder(
            builder: (prefs) => Text(prefs.userEmail),
          ),
        ],
      ),
    );
  }
}

// That's all you need to know! 🎉
