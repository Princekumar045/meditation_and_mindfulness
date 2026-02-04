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
<<<<<<< HEAD
import 'screens/breathing_screen.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
import 'screens/yoga_screen.dart';
import 'screens/journal_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/stats_screen.dart';
<<<<<<< HEAD
import 'screens/community_screen.dart';
import 'screens/sleep_stories_screen.dart';
import 'screens/courses_screen.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
import 'services/notification_service.dart';
import 'services/offline_storage_service.dart';
import 'services/connectivity_service.dart';
import 'services/auth_service.dart';
<<<<<<< HEAD
import 'services/user_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await OfflineStorageService.initialize();
  await UserPreferences.instance.initialize();

  final authService = AuthService();
  await authService.initialize();
  debugPrint('✅ AuthService initialized');

  try {
    final notificationService = NotificationService();
    await notificationService.initialize();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
=======

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize offline storage service
  await OfflineStorageService.initialize();
  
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
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      await Future.delayed(const Duration(milliseconds: 500));
      try {
        await notificationService.requestPermissions();
        debugPrint('✅ Notification permissions requested');
      } catch (e) {
<<<<<<< HEAD
        debugPrint(
            '⚠️ Notification permission error (safe to ignore on emulator): $e');
=======
        debugPrint('⚠️ Notification permission error (safe to ignore on emulator): $e');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      }
    });
  } catch (e) {
    debugPrint('⚠️ Notification service initialization error: $e');
  }
<<<<<<< HEAD

  final connectivityService = ConnectivityService();
  await connectivityService.initialize();

=======
  
  // Initialize connectivity service
  final connectivityService = ConnectivityService();
  await connectivityService.initialize();
  
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  runApp(MindEaseApp(authService: authService));
}

class MindEaseApp extends StatelessWidget {
  final AuthService authService;

  const MindEaseApp({super.key, required this.authService});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authService),
        ChangeNotifierProvider.value(value: UserPreferences.instance),
      ],
=======
    return ChangeNotifierProvider.value(
      value: authService,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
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
<<<<<<< HEAD
          '/breathing': (context) => const BreathingScreen(),
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
          '/yoga': (context) => const YogaScreen(),
          '/journal': (context) => const JournalScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/stats': (context) => const StatsScreen(),
<<<<<<< HEAD
          '/community': (context) => const CommunityScreen(),
          '/sleep-stories': (context) => const SleepStoriesScreen(),
          '/courses': (context) => const CoursesScreen(),
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        },
      ),
    );
  }
}
