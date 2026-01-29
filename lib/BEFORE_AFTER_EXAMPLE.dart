/// BEFORE AND AFTER - See how much simpler it is now!

// ============================================================
// ❌ OLD WAY (Complex - DON'T use this anymore)
// ============================================================

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../services/user_preferences.dart';
import '../widgets/prefs_widgets.dart';

class OldHomeScreen extends StatefulWidget {
  const OldHomeScreen({super.key});

  @override
  State<OldHomeScreen> createState() => _OldHomeScreenState();
}

class _OldHomeScreenState extends State<OldHomeScreen> {
  String _userName = 'User';
  String _greeting = 'Good Morning';

  @override
  void initState() {
    super.initState();
    _loadUserData(); // Need to call this manually
  }

  Future<void> _loadUserData() async {
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final name = authService.userName ?? 'User';
      final hour = DateTime.now().hour;
      String greeting;
      if (hour < 12) {
        greeting = 'Good Morning';
      } else if (hour < 17) {
        greeting = 'Good Afternoon';
      } else {
        greeting = 'Good Evening';
      }
      if (mounted) {
        setState(() {
          _userName = name;
          _greeting = greeting;
        });
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Text('$_greeting, $_userName'), // Uses state variables
    );
  }
}

// ============================================================
// ✅ NEW WAY (Simple - Use this!)
// ============================================================
// Note: Uses imports from top of file

class NewHomeScreen extends StatelessWidget {
  const NewHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GreetingText(), // That's it! ✨
      // Or if you want more control:
      // body: PrefsBuilder(
      //   builder: (prefs) => Text('Hello, ${prefs.userName}!'),
      // ),
    );
  }
}

// ============================================================
// ✅ THREE SIMPLE WAYS TO USE PREFERENCES
// ============================================================
// Note: Uses imports from top of file

class ExampleUsageScreen extends StatelessWidget {
  const ExampleUsageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // WAY 1: Direct access (no rebuild on changes)
    final userName = UserPreferences.instance.userName;
    
    // WAY 2: Provider (rebuilds widget when preferences change)
    final prefs = Provider.of<UserPreferences>(context);
    
    // WAY 3: Context extension (super simple!)
    final email = context.userEmail;

    return Scaffold(
      appBar: AppBar(title: const Text('Preferences Demo')),
      body: Column(
        children: [
          // Example showing all three ways work:
          Text('Way 1: $userName'),
          Text('Way 2: ${prefs.userName}'),
          Text('Way 3: $email'),
          
          // Helper widget - simplest way!
          const GreetingText(),
          
          // Or build your own with PrefsBuilder
          PrefsBuilder(
            builder: (prefs) => Text('Email: ${prefs.userEmail}'),
          ),
          
          // Or use Consumer for part of the screen
          Consumer<UserPreferences>(
            builder: (context, prefs, child) {
              return SwitchListTile(
                title: const Text('Notifications'),
                value: prefs.notificationsEnabled,
                onChanged: (value) async {
                  await prefs.setNotificationsEnabled(value);
                  // UI updates automatically!
                },
              );
            },
          ),
          
          // Change user name button
          ElevatedButton(
            onPressed: () async {
              // Just call the method - all screens update automatically!
              await UserPreferences.instance.setUserName('New Name');
            },
            child: const Text('Change Name'),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// ✅ REAL WORLD EXAMPLE - Settings Screen
// ============================================================

class SimpleSettingsScreen extends StatelessWidget {
  const SimpleSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: Consumer<UserPreferences>(
        builder: (context, prefs, child) {
          return ListView(
            children: [
              // User info section
              ListTile(
                title: const Text('Name'),
                subtitle: Text(prefs.userName),
                trailing: const Icon(Icons.edit),
                onTap: () => _showEditNameDialog(context),
              ),
              
              ListTile(
                title: const Text('Email'),
                subtitle: Text(prefs.userEmail),
              ),
              
              const Divider(),
              
              // Settings switches - super simple!
              PreferenceSwitch(
                title: 'Notifications',
                subtitle: 'Get daily reminders',
                value: prefs.notificationsEnabled,
                onChanged: (value) => prefs.setNotificationsEnabled(value),
              ),
              
              // Daily goal slider
              ListTile(
                title: const Text('Daily Goal'),
                subtitle: Text('${prefs.dailyGoalMinutes} minutes'),
              ),
              Slider(
                value: prefs.dailyGoalMinutes.toDouble(),
                min: 5,
                max: 60,
                divisions: 11,
                label: '${prefs.dailyGoalMinutes} min',
                onChanged: (value) => prefs.setDailyGoalMinutes(value.toInt()),
              ),
              
              // Logout button
              ListTile(
                title: const Text('Logout'),
                leading: const Icon(Icons.logout, color: Colors.red),
                onTap: () async {
                  await prefs.clearAll();
                  if (context.mounted) {
                    Navigator.of(context).pushReplacementNamed('/login');
                  }
                },
              ),
            ],
          );
        },
      ),
    );
  }

  void _showEditNameDialog(BuildContext context) {
    final controller = TextEditingController(
      text: UserPreferences.instance.userName,
    );
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Name'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              await UserPreferences.instance.setUserName(controller.text);
              if (context.mounted) Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

// ============================================================
// KEY TAKEAWAYS
// ============================================================

/*
✅ No more setState() for user data
✅ No more manual loading in initState()
✅ Changes update ALL screens automatically
✅ Can use helper widgets or custom builder
✅ Three ways to access: direct, Provider, or Consumer
✅ Easy to read and write preferences
✅ Type-safe - no string keys!

📝 Use PrefsBuilder or Consumer when you want automatic updates
📝 Use UserPreferences.instance directly for one-time reads/writes
📝 Use helper widgets (GreetingText, UserNameText) for common cases
*/
