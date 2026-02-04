import 'dart:ui';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme.dart';
import '../services/auth_service.dart';
import '../services/offline_storage_service.dart';
<<<<<<< HEAD
// import '../services/share_service.dart'; // Unused - kept for future use
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
import '../widgets/offline_banner.dart';
import 'notification_settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _quickActionsController =
      PageController(viewportFraction: 0.86);
  double _currentPage = 0.0;
  String _userName = 'User';
  String _greeting = 'Good Morning';
  int _totalMinutes = 0;
  int _currentStreak = 0;
  int _totalSessions = 0;
  bool _isLoadingStats = false;

  void _onTab(int index) {
    debugPrint('🔘 Bottom nav tapped: $index');

    switch (index) {
      case 0:
        // Already on home - just update UI
<<<<<<< HEAD
        debugPrint(' Already on Home');
=======
        debugPrint('📍 Already on Home');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        setState(() => _selectedIndex = 0);
        break;
      case 1:
        // Navigate to Stats - don't persist selection
<<<<<<< HEAD
        debugPrint(' Navigating to Stats');
=======
        debugPrint('📊 Navigating to Stats');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        Navigator.pushNamed(context, '/stats').then((_) {
          // Reset to home when returning
          if (mounted) {
            setState(() => _selectedIndex = 0);
          }
        });
        break;
      case 2:
<<<<<<< HEAD
        // Navigate to Community (Leaderboard)
        debugPrint('🏆 Navigating to Community');
        Navigator.pushNamed(context, '/community').then((_) {
          // Reset to home when returning
          if (mounted) {
            setState(() => _selectedIndex = 0);
          }
        });
        break;
      case 3:
        // Navigate to Settings (Profile page) - don't persist selection
        debugPrint(' Navigating to Settings/Profile');
=======
        // Navigate to Leaderboard (placeholder)
        debugPrint('🏆 Leaderboard tapped');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('🏆 Leaderboard coming soon!'),
            duration: Duration(seconds: 2),
          ),
        );
        break;
      case 3:
        // Navigate to Settings (Profile page) - don't persist selection
        debugPrint('⚙️ Navigating to Settings/Profile');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        Navigator.pushNamed(context, '/profile').then((_) {
          // Reset to home when returning
          if (mounted) {
            setState(() => _selectedIndex = 0);
          }
        });
        break;
    }
  }

  @override
  void initState() {
    super.initState();
<<<<<<< HEAD
    _quickActionsController.addListener(() {
      if (_quickActionsController.hasClients &&
          _quickActionsController.page != null) {
        setState(() => _currentPage = _quickActionsController.page ?? 0.0);
      }
    });
=======
    _quickActionsController.addListener(() =>
        setState(() => _currentPage = _quickActionsController.page ?? 0.0));
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    _loadUserData();
    _loadStats();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Reload user data and stats when returning to this screen
    _loadUserData();
    _loadStats();
    // Reset selected index to home
    if (_selectedIndex != 0) {
      setState(() => _selectedIndex = 0);
    }
  }

  Future<void> _loadUserData() async {
<<<<<<< HEAD
    try {
      final authService = Provider.of<AuthService>(context, listen: false);
      final name = authService.userName ?? 'User';
      final hour = DateTime.now().hour;
      String greeting;
      if (hour < 12) {
        greeting = 'Good Morning';
      } else if (hour < 17) {
        greeting = 'Good Afternoon';
      } else if (hour < 21) {
        greeting = 'Good Evening';
      } else {
        greeting = 'Good Night';
      }
      if (mounted) {
        setState(() {
          _userName = name;
          _greeting = greeting;
        });
        debugPrint('✅ Home: User data loaded - $greeting, $name');
      }
    } catch (e) {
      debugPrint('❌ Home: Error loading user data: $e');
=======
    final authService = Provider.of<AuthService>(context, listen: false);
    final name = authService.userName ?? 'User';
    final hour = DateTime.now().hour;
    String greeting;
    if (hour < 12) {
      greeting = 'Good Morning';
    } else if (hour < 17) {
      greeting = 'Good Afternoon';
    } else if (hour < 21) {
      greeting = 'Good Evening';
    } else {
      greeting = 'Good Night';
    }
    if (mounted) {
      setState(() {
        _userName = name;
        _greeting = greeting;
      });
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    }
  }

  Future<void> _loadStats() async {
    if (_isLoadingStats) return;

    setState(() => _isLoadingStats = true);

    try {
      // Load statistics from offline storage
      final minutes = await OfflineStorageService.getTotalMeditationMinutes();
      final streak = await OfflineStorageService.getMeditationStreak();
      final yogaSessions = await OfflineStorageService.getTotalYogaSessions();
      final meditationSessions =
          (await OfflineStorageService.getMeditationSessions()).length;

<<<<<<< HEAD
      debugPrint(
          '📊 Stats loaded - Minutes: $minutes, Streak: $streak, Sessions: $meditationSessions, Yoga: $yogaSessions');

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      if (mounted) {
        setState(() {
          _totalMinutes = minutes;
          _currentStreak = streak;
          _totalSessions = meditationSessions + yogaSessions;
          _isLoadingStats = false;
        });
<<<<<<< HEAD
        debugPrint(
            '✅ Stats updated in UI - Total Minutes: $_totalMinutes, Total Sessions: $_totalSessions, Streak: $_currentStreak');
      }
    } catch (e) {
      debugPrint('❌ Error loading stats: $e');
=======
      }
    } catch (e) {
      debugPrint('Error loading stats: $e');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      if (mounted) {
        setState(() => _isLoadingStats = false);
      }
    }
  }

<<<<<<< HEAD
  // Unused - kept for future use
  // void _showShareOptions() {
  //   ShareService().showShareDialog(
  //     context,
  //     {
  //       'totalMinutes': _totalMinutes,
  //       'currentStreak': _currentStreak,
  //       'totalSessions': _totalSessions,
  //     },
  //   );
  // }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  @override
  void dispose() {
    _quickActionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bgGradient = LinearGradient(
      colors: [
<<<<<<< HEAD
        theme.colorScheme.primary.withAlpha(235),
        theme.colorScheme.secondary.withAlpha(15)
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );

    // Define unique gradients for each feature
    final meditationGradient = const LinearGradient(
      colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final breathingGradient = const LinearGradient(
      colors: [Color(0xFF2EBFA5), Color(0xFF13B58C)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final yogaGradient = const LinearGradient(
      colors: [Color(0xFFFF6B6B), Color(0xFFFF8E53)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final sleepGradient = const LinearGradient(
      colors: [Color(0xFF4E54C8), Color(0xFF8F94FB)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    final journalGradient = const LinearGradient(
      colors: [Color(0xFFF093FB), Color(0xFFF5576C)],
=======
        theme.colorScheme.surface,
        theme.colorScheme.primary.withAlpha(15)
      ],
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(
            child: Stack(
              children: [
                Container(decoration: BoxDecoration(gradient: bgGradient)),
                Positioned(
                  top: -80,
                  left: -60,
                  child: _DecorativeBlob(size: 220, colors: [
<<<<<<< HEAD
                    Colors.purple.withOpacity(0.3),
                    Colors.blue.withOpacity(0.15)
                  ]),
                ),
                Positioned(
                  top: 100,
                  right: -50,
                  child: _DecorativeBlob(size: 180, colors: [
                    Colors.pink.withOpacity(0.2),
                    Colors.purple.withOpacity(0.1)
                  ]),
                ),
                Positioned(
                  bottom: 150,
                  left: -40,
                  child: _DecorativeBlob(size: 160, colors: [
                    Colors.cyan.withOpacity(0.15),
                    Colors.blue.withOpacity(0.08)
=======
                    theme.colorScheme.secondary.withAlpha(46),
                    theme.colorScheme.secondary.withAlpha(15)
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                  ]),
                ),
                SafeArea(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        child: Row(
                          children: [
                            Consumer<AuthService>(
                              builder: (context, authService, child) {
                                final profilePicPath =
                                    authService.profilePicturePath;

                                return Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                          color: Colors.black.withAlpha(12),
                                          blurRadius: 10,
                                          offset: const Offset(0, 6))
                                    ],
                                  ),
                                  child: profilePicPath != null &&
                                          File(profilePicPath).existsSync()
                                      ? CircleAvatar(
                                          radius: 24,
                                          backgroundImage:
                                              FileImage(File(profilePicPath)),
                                        )
                                      : const CircleAvatar(
                                          radius: 24,
                                          backgroundColor: Color(0xFFEEF7FF),
                                          child: Icon(Icons.person,
                                              color: Colors.black54),
                                        ),
                                );
                              },
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
<<<<<<< HEAD
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  ShaderMask(
                                    shaderCallback: (bounds) =>
                                        const LinearGradient(
                                      colors: [Colors.white, Color(0xFFE1BEE7)],
                                    ).createShader(bounds),
                                    child: Text('$_greeting, $_userName',
                                        style: theme.textTheme.headlineSmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.w900,
                                                fontSize: 20,
                                                color: Colors.white),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis),
                                  ),
                                  const SizedBox(height: 6),
                                  Text('Breathe. Be here now. ✨',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                              color:
                                                  Colors.white.withOpacity(0.9),
                                              fontSize: 14,
                                              letterSpacing: 0.5),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis),
=======
                                children: [
                                  Text('$_greeting, $_userName',
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(
                                              fontWeight: FontWeight.w800,
                                              fontSize: 18,
                                              color: Colors.white),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis),
                                  const SizedBox(height: 6),
                                  Text('Breathe. Be here now.',
                                      style: theme.textTheme.bodyMedium
                                          ?.copyWith(
                                              color: Colors.white
                                                  .withOpacity(0.85),
                                              fontSize: 14)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                ],
                              ),
                            ),
                            _GlassIconButton(
                                icon: Icons.notifications_none,
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const NotificationSettingsScreen(),
                                    ),
                                  );
                                }),
                          ],
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Padding(
<<<<<<< HEAD
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // First row: Streak card full width
                                _StreakCard(streak: _currentStreak),
                                const SizedBox(height: 12),
                                // Second row: Total Minutes and Total Sessions side by side
                                Row(
                                  children: [
                                    Expanded(
                                      child: _LargeWhiteStat(
                                        title: 'Total Minutes',
                                        value: _isLoadingStats
                                            ? '...'
                                            : '${_totalMinutes}m',
                                        icon: Icons.access_time,
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _LargeWhiteStat(
                                        title: 'Total Sessions',
                                        value: _isLoadingStats
                                            ? '...'
                                            : '$_totalSessions',
                                        icon: Icons.check_circle,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Container(
                                      width: 4,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        gradient: primaryGradient,
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text('Quick Actions',
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 18,
                                                  color: Colors.white,
                                                  letterSpacing: 0.5),
                                          overflow: TextOverflow.ellipsis),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 90,
                                  child: PageView.builder(
                                    controller: _quickActionsController,
                                    padEnds: true,
                                    itemCount: 5,
=======
                            padding: EdgeInsets.fromLTRB(20, 8, 20,
                                100 + MediaQuery.of(context).padding.bottom),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          _StreakCard(streak: _currentStreak),
                                          const SizedBox(height: 12),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                        flex: 3,
                                        child: Column(children: [
                                          _LargeWhiteStat(
                                              title: 'Total Minutes',
                                              value: '${_totalMinutes}m',
                                              icon: Icons.access_time),
                                        ])),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Text('Quick Actions',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white)),
                                const SizedBox(height: 12),
                                SizedBox(
                                  height: 100,
                                  child: PageView.builder(
                                    controller: _quickActionsController,
                                    padEnds: true,
                                    itemCount: 4,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                    itemBuilder: (context, index) {
                                      final items = [
                                        {
                                          'title': 'Meditation',
<<<<<<< HEAD
                                          'icon': Icons.spa,
                                          'route': '/meditation',
                                          'gradient': meditationGradient,
                                        },
                                        {
                                          'title': 'Breathing',
                                          'icon': Icons.air,
                                          'route': '/breathing',
                                          'gradient': breathingGradient,
=======
                                          'icon': Icons.self_improvement,
                                          'route': '/meditation'
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                        },
                                        {
                                          'title': 'Yoga',
                                          'icon': Icons.sports_gymnastics,
<<<<<<< HEAD
                                          'route': '/yoga',
                                          'gradient': yogaGradient,
                                        },
                                        {
                                          'title': 'Sleep Stories',
                                          'icon': Icons.bedtime,
                                          'route': '/sleep-stories',
                                          'gradient': sleepGradient,
=======
                                          'route': '/yoga'
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                        },
                                        {
                                          'title': 'Journal',
                                          'icon': Icons.book,
<<<<<<< HEAD
                                          'route': '/journal',
                                          'gradient': journalGradient,
=======
                                          'route': '/journal'
                                        },
                                        {
                                          'title': 'Sleep',
                                          'icon': Icons.bedtime,
                                          'route': '/sleep'
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                        },
                                      ];
                                      final it = items[index];
                                      final scale = (1 -
                                              ((index - _currentPage).abs() *
                                                  0.12))
                                          .clamp(0.88, 1.0);
                                      return Padding(
                                        padding: EdgeInsets.only(
                                            left: index == 0 ? 8 : 10,
<<<<<<< HEAD
                                            right: index == 4 ? 16 : 10),
=======
                                            right: index == 3 ? 16 : 10),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                        child: Transform.scale(
                                          scale: scale,
                                          child: _ReadableQuickActionCard(
                                            title: it['title'] as String,
                                            icon: it['icon'] as IconData,
                                            onTap: () => Navigator.pushNamed(
                                                context, it['route'] as String),
<<<<<<< HEAD
                                            accent: it['gradient'] as LinearGradient,
=======
                                            accent: primaryGradient,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
<<<<<<< HEAD
                                const SizedBox(height: 16),
                                Row(
                                  children: [
                                    Container(
                                      width: 4,
                                      height: 20,
                                      decoration: BoxDecoration(
                                        gradient: purpleBlueGradient,
                                        borderRadius: BorderRadius.circular(2),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text('Highlights',
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w800,
                                                  fontSize: 18,
                                                  color: Colors.white,
                                                  letterSpacing: 0.5),
                                          overflow: TextOverflow.ellipsis),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.15),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          '$_totalSessions done',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                GridView.count(
                                  crossAxisCount: 2,
                                  shrinkWrap: true,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  physics: const NeverScrollableScrollPhysics(),
                                  childAspectRatio: 1.0,
                                  children: [
                                    _HomeFeatureTile(
                                        title: 'Meditation',
                                        subtitle: '10 min • Focused breathing',
                                        icon: Icons.spa,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/meditation'),
                                        accent: meditationGradient),
                                    _HomeFeatureTile(
                                        title: 'Breathing',
                                        subtitle: 'Calm your mind',
                                        icon: Icons.air,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/breathing'),
                                        accent: breathingGradient),
                                    _HomeFeatureTile(
                                        title: 'Yoga',
                                        subtitle: '15 min • Gentle flow',
                                        icon: Icons.sports_gymnastics,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/yoga'),
                                        accent: yogaGradient),
                                    _HomeFeatureTile(
                                        title: 'Sleep Stories',
                                        subtitle: 'Drift off peacefully',
                                        icon: Icons.bedtime,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/sleep-stories'),
                                        accent: sleepGradient),
                                    _HomeFeatureTile(
                                        title: 'Journal',
                                        subtitle: 'Reflect & track progress',
                                        icon: Icons.book,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/journal'),
                                        accent: journalGradient),
=======
                                const SizedBox(height: 18),
                                Text('Highlights',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: Colors.white)),
                                const SizedBox(height: 12),
                                GridView.count(
                                  crossAxisCount: 2,
                                  shrinkWrap: true,
                                  crossAxisSpacing: 16,
                                  mainAxisSpacing: 16,
                                  physics: const NeverScrollableScrollPhysics(),
                                  childAspectRatio: 0.92,
                                  children: [
                                    _HomeFeatureTile(
                                        title: 'Daily Session',
                                        subtitle: '10 min • Focused breathing',
                                        icon: Icons.play_circle_fill,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/meditation'),
                                        accent: purpleBlueGradient),
                                    _HomeFeatureTile(
                                        title: 'Start Yoga',
                                        subtitle: '15 min • Gentle flow',
                                        icon: Icons.self_improvement,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/yoga'),
                                        accent: greenGradient),
                                    _HomeFeatureTile(
                                        title: 'Write Journal',
                                        subtitle: 'Reflect on your day',
                                        icon: Icons.book,
                                        onTap: () => Navigator.pushNamed(
                                            context, '/journal'),
                                        accent: orangeGradient),
                                    _HomeFeatureTile(
                                        title: 'Mood Check',
                                        subtitle: 'How are you feeling?',
                                        icon: Icons.sentiment_satisfied,
                                        onTap: () {},
                                        accent: pinkGradient),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
<<<<<<< HEAD
      floatingActionButton: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: primaryGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.primary.withAlpha(102),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () => Navigator.pushNamed(context, '/meditation'),
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(
            Icons.spa,
            size: 28,
            color: Colors.white,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              height: 70,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(242),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _ModernNavItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    selected: _selectedIndex == 0,
                    onTap: () => _onTab(0),
                  ),
                  _ModernNavItem(
                    icon: Icons.bar_chart_rounded,
                    label: 'Stats',
                    selected: _selectedIndex == 1,
                    onTap: () => _onTab(1),
                  ),
                  const SizedBox(width: 64),
                  _ModernNavItem(
                    icon: Icons.people_rounded,
                    label: 'Community',
                    selected: _selectedIndex == 2,
                    onTap: () => _onTab(2),
                  ),
                  _ModernNavItem(
                    icon: Icons.person_rounded,
                    label: 'Profile',
                    selected: _selectedIndex == 3,
                    onTap: () => _onTab(3),
                  ),
                ],
=======
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 6.0),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                height: 64,
                decoration: BoxDecoration(color: Colors.white.withAlpha(178)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _BottomNavItem(
                        icon: Icons.home,
                        label: 'Home',
                        selected: _selectedIndex == 0,
                        onTap: () => _onTab(0)),
                    _BottomNavItem(
                        icon: Icons.show_chart,
                        label: 'Stats',
                        selected: _selectedIndex == 1,
                        onTap: () => _onTab(1)),
                    const SizedBox(width: 48),
                    _BottomNavItem(
                        icon: Icons.leaderboard,
                        label: 'Leaderboard',
                        selected: _selectedIndex == 2,
                        onTap: () => _onTab(2)),
                    _BottomNavItem(
                        icon: Icons.settings,
                        label: 'Settings',
                        selected: _selectedIndex == 3,
                        onTap: () => _onTab(3)),
                  ],
                ),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DecorativeBlob extends StatelessWidget {
  final double size;
  final List<Color> colors;
  const _DecorativeBlob({required this.size, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
            shape: BoxShape.circle, gradient: RadialGradient(colors: colors)));
  }
}

class _GlassIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const _GlassIconButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
        child: Material(
            color: Colors.white.withAlpha(51),
            child: IconButton(
                icon: Icon(icon, color: Colors.white), onPressed: onPressed)),
      ),
    );
  }
}

class _ReadableQuickActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final LinearGradient accent;
  const _ReadableQuickActionCard(
      {required this.title,
      required this.icon,
      required this.onTap,
      required this.accent});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 16,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Material(
            color: Colors.white.withOpacity(0.95),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        gradient: accent,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: accent.colors.first.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Icon(icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: Colors.black87,
                          letterSpacing: -0.3,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.chevron_right,
                        color: Colors.black54,
                        size: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
=======
    return Material(
      color: Colors.white,
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                  color: Colors.black.withAlpha(15),
                  blurRadius: 12,
                  offset: const Offset(0, 6))
            ],
          ),
          child: Row(children: [
            Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    gradient: accent, borderRadius: BorderRadius.circular(14)),
                child: Icon(icon, color: Colors.white)),
            const SizedBox(width: 14),
            Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 16,
                        color: Colors.black87))),
            const Icon(Icons.chevron_right, color: Colors.black38)
          ]),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final int streak;
  const _StreakCard({required this.streak});

  @override
  Widget build(BuildContext context) {
    return Container(
<<<<<<< HEAD
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FE),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: -5,
          ),
          const BoxShadow(
            color: Colors.white,
            blurRadius: 10,
            offset: Offset(-5, -5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              // Hexagonal icon container
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF6B6B), Color(0xFFFFAA00)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF6B6B).withOpacity(0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                  ),
                  TweenAnimationBuilder<double>(
                    duration: const Duration(milliseconds: 800),
                    tween: Tween(begin: 0.8, end: 1.0),
                    curve: Curves.elasticOut,
                    builder: (context, scale, child) {
                      return Transform.scale(
                        scale: scale,
                        child: const Text(
                          '🔥',
                          style: TextStyle(fontSize: 23),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Current Streak',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.4,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    const SizedBox(height: 1),
                    TweenAnimationBuilder<int>(
                      duration: const Duration(milliseconds: 1000),
                      tween: IntTween(begin: 0, end: streak),
                      builder: (context, value, child) {
                        return ShaderMask(
                          shaderCallback: (bounds) => const LinearGradient(
                            colors: [Color(0xFFFF6B6B), Color(0xFFFFAA00)],
                          ).createShader(bounds),
                          child: Text(
                            '$value ${value == 1 ? 'Day' : 'Days'}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.8,
                              height: 1.1,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFFF6B6B).withOpacity(0.15),
                    const Color(0xFFFFAA00).withOpacity(0.15),
                  ],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('💪', style: TextStyle(fontSize: 13)),
                  const SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      'Keep the fire burning!',
                      style: TextStyle(
                        color: Colors.grey.shade700,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
=======
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          gradient: primaryGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(15),
                blurRadius: 12,
                offset: const Offset(0, 6))
          ]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('🔥 Streak', style: TextStyle(color: Colors.white)),
        const SizedBox(height: 8),
        Text('$streak ${streak == 1 ? 'day' : 'days'}',
            style: const TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold))
      ]),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;
  const _MiniStat(
      {required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 8,
              offset: const Offset(0, 4))
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 18, color: Colors.black54),
              ),
              const SizedBox(width: 8),
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(color: Colors.black54, fontSize: 12)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        ],
      ),
    );
  }
}

<<<<<<< HEAD
=======
class _GlassStatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const _GlassStatCard(
      {required this.title, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
      decoration: BoxDecoration(
          color: Colors.white.withAlpha(230),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(10),
                blurRadius: 10,
                offset: const Offset(0, 6))
          ]),
      child: Row(children: [
        Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, size: 20)),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          Text(title, style: const TextStyle(color: Colors.black54))
        ])
      ]),
    );
  }
}

>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
class _LargeWhiteStat extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const _LargeWhiteStat(
      {required this.title, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    // Different colors for different stats
    final gradient = title.contains('Minutes')
        ? const LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xFF2EBFA5), Color(0xFF13B58C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );

    final accentColor = title.contains('Minutes')
        ? const Color(0xFF667EEA)
        : const Color(0xFF2EBFA5);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 15, 15, 15),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
            spreadRadius: -2,
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative circles in background
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            right: 10,
            bottom: -10,
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.08),
              ),
            ),
          ),
          // Main content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, color: Colors.white, size: 18),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.trending_up,
                      color: Colors.white,
                      size: 15,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 800),
                tween: Tween(begin: 0.0, end: 1.0),
                builder: (context, opacity, child) {
                  return Opacity(
                    opacity: opacity,
                    child: Text(
                      value,
                      style: const TextStyle(
                        fontSize: 33,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: -1.5,
                        height: 1.0,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                },
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ],
      ),
=======
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withAlpha(12),
                blurRadius: 12,
                offset: const Offset(0, 6))
          ]),
      child: Row(children: [
        Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withAlpha(20),
                borderRadius: BorderRadius.circular(12)),
            child: Icon(icon,
                color: Theme.of(context).colorScheme.primary, size: 22)),
        const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value,
              style:
                  const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(color: Colors.black54))
        ])
      ]),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    );
  }
}

class _HomeFeatureTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final LinearGradient? accent;
  const _HomeFeatureTile(
      {required this.title,
      required this.subtitle,
      required this.icon,
      required this.onTap,
      this.accent});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Material(
            color: Colors.white.withOpacity(0.9),
            child: InkWell(
              onTap: onTap,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.white.withOpacity(0.5),
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        gradient: accent ?? primaryGradient,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: (accent?.colors.first ?? Colors.blue)
                                .withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          )
                        ],
                      ),
                      child: Icon(icon, color: Colors.white, size: 22),
                    ),
                    const SizedBox(height: 7),
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13.5,
                                  color: Colors.black87,
                                  letterSpacing: -0.3),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1),
                          const SizedBox(height: 1),
                          Text(subtitle,
                              style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  height: 1.2),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 2),
                        ],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          gradient: accent ?? primaryGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_forward,
                          color: Colors.white,
                          size: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
=======
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Material(
        child: InkWell(
          onTap: onTap,
          child: Row(
            children: [
              Container(
                width: 8,
                decoration: BoxDecoration(
                  gradient: accent ?? primaryGradient,
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16)),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8)),
                        child: Icon(icon),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(title,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: Colors.black87)),
                            const SizedBox(height: 6),
                            Text(subtitle,
                                style: const TextStyle(
                                    color: Colors.black54, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
          ),
        ),
      ),
    );
  }
}

<<<<<<< HEAD
class _ModernNavItem extends StatelessWidget {
=======
class _BottomNavItem extends StatelessWidget {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
<<<<<<< HEAD

  const _ModernNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected ? theme.colorScheme.primary : Colors.grey.shade600;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary.withAlpha(25)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.all(selected ? 4 : 0),
              child: Icon(
                icon,
                color: color,
                size: selected ? 26 : 24,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                color: color,
                fontSize: selected ? 12 : 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
              ),
              child: Text(label),
            ),
          ],
        ),
      ),
    );
  }
}

// Unused - kept for future use
// class _BottomNavItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool selected;
//   final VoidCallback onTap;

//   const _BottomNavItem({
//     required this.icon,
//     required this.label,
//     required this.selected,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final color =
//         selected ? Theme.of(context).colorScheme.primary : Colors.black54;
//     return GestureDetector(
//       onTap: onTap,
//       child: SizedBox(
//         width: 64,
//         height: double.infinity,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: color),
//             const SizedBox(height: 4),
//             FittedBox(
//               child: Text(
//                 label,
//                 style: TextStyle(
//                   color: color,
//                   fontSize: 11,
//                   fontWeight: FontWeight.w600,
//                 ),
//                 maxLines: 1,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
=======
  const _BottomNavItem(
      {required this.icon,
      required this.label,
      required this.selected,
      required this.onTap});
  @override
  Widget build(BuildContext context) {
    final color =
        selected ? Theme.of(context).colorScheme.primary : Colors.black54;
    return GestureDetector(
        onTap: onTap,
        child: SizedBox(
            width: 64,
            height: double.infinity,
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, color: color),
              const SizedBox(height: 4),
              FittedBox(
                  child: Text(label,
                      style: TextStyle(
                          color: color,
                          fontSize: 11,
                          fontWeight: FontWeight.w600),
                      maxLines: 1))
            ])));
  }
}
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
