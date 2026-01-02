import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/user_preferences.dart';

/// Helper widgets to make UserPreferences super easy to use in any screen!

/// Simply wrap any widget to give it access to preferences
/// Example: PrefsBuilder(builder: (prefs) => Text(prefs.userName))
class PrefsBuilder extends StatelessWidget {
  final Widget Function(UserPreferences prefs) builder;

  const PrefsBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return Consumer<UserPreferences>(
      builder: (context, prefs, child) => builder(prefs),
    );
  }
}

/// Display user name anywhere
/// Example: UserNameText()
class UserNameText extends StatelessWidget {
  final TextStyle? style;
  final String prefix;

  const UserNameText({
    super.key,
    this.style,
    this.prefix = '',
  });

  @override
  Widget build(BuildContext context) {
    return PrefsBuilder(
      builder: (prefs) => Text(
        '$prefix${prefs.userName}',
        style: style,
      ),
    );
  }
}

/// Quick greeting widget
/// Example: GreetingText() shows "Hello, John!"
class GreetingText extends StatelessWidget {
  final TextStyle? style;

  const GreetingText({super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return PrefsBuilder(
      builder: (prefs) {
        final hour = DateTime.now().hour;
        String greeting;
        if (hour < 12) {
          greeting = 'Good Morning';
        } else if (hour < 17) {
          greeting = 'Good Afternoon';
        } else {
          greeting = 'Good Evening';
        }
        return Text(
          '$greeting, ${prefs.userName}! 👋',
          style: style,
        );
      },
    );
  }
}

/// Easy settings switch for any boolean preference
class PreferenceSwitch extends StatelessWidget {
  final String title;
  final bool value;
  final Function(bool) onChanged;
  final String? subtitle;

  const PreferenceSwitch({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).colorScheme.primary,
    );
  }
}

/// Helper to get preferences without rebuilding the widget
/// Use when you just need to call a method but don't need to listen to changes
extension UserPrefsContext on BuildContext {
  UserPreferences get prefs => UserPreferences.instance;

  // Quick access methods
  String get userName => prefs.userName;
  String get userEmail => prefs.userEmail;
  bool get isOnboardingDone => prefs.isOnboardingComplete;
}
