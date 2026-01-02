import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'screens/splash_screen.dart';
import 'theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/meditation_screen.dart';
import 'screens/breathing_screen.dart';
import 'screens/yoga_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/stats_screen.dart';
import 'screens/community_screen.dart';
import 'screens/sleep_stories_screen.dart';
import 'screens/courses_screen.dart';
import 'services/notification_service.dart';
import 'services/offline_storage_service.dart';
import 'services/connectivity_service.dart';
import 'services/auth_service.dart';
import 'services/user_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize offline storage service
  await OfflineStorageService.initialize();

  // Initialize user preferences (NEW - easy access everywhere!)
  await UserPreferences.instance.initialize();
  debugPrint('✅ UserPreferences initialized');

  // Initialize authentication service
  final authService = AuthService();
  await authService.initialize();
  debugPrint('✅ AuthService initialized');

  // Initialize notification service
  try {
    final notificationService = NotificationService();
    await notificationService.initialize();
    // Delay permission request to ensure Android context is ready
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Add delay for emulator stability
      await Future.delayed(const Duration(milliseconds: 500));
      try {
        await notificationService.requestPermissions();
        debugPrint('✅ Notification permissions requested');
      } catch (e) {
        debugPrint(
            '⚠️ Notification permission error (safe to ignore on emulator): $e');
      }
    });
  } catch (e) {
    debugPrint('⚠️ Notification service initialization error: $e');
  }

  // Initialize connectivity service
  final connectivityService = ConnectivityService();
  await connectivityService.initialize();

  runApp(MindEaseApp(authService: authService));
}

class MindEaseApp extends StatelessWidget {
  final AuthService authService;

  const MindEaseApp({super.key, required this.authService});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authService),
        ChangeNotifierProvider.value(value: UserPreferences.instance),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'MindEase',
        theme: buildAppTheme(),
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/onboarding': (context) => const OnboardingScreen(),
          '/login': (context) => const LoginScreen(),
          '/signup': (context) => const SignupScreen(),
          '/home': (context) => const HomeScreen(),
          '/meditation': (context) => const MeditationScreen(),
          '/breathing': (context) => const BreathingScreen(),
          '/yoga': (context) => const YogaScreen(),
          '/journal': (context) => const JournalScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/stats': (context) => const StatsScreen(),
          '/community': (context) => const CommunityScreen(),
          '/sleep-stories': (context) => const SleepStoriesScreen(),
          '/courses': (context) => const CoursesScreen(),
        },
      ),
    );
  }
}
