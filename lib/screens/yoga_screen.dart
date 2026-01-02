import 'package:flutter/material.dart';
import '../theme.dart';
import '../models/yoga_models.dart';
import '../services/yoga_service.dart';
import 'yoga_session_screen.dart';
import 'home_screen.dart';
import '../widgets/offline_banner.dart';

class YogaScreen extends StatefulWidget {
  const YogaScreen({super.key});

  @override
  State<YogaScreen> createState() => _YogaScreenState();
}

class _YogaScreenState extends State<YogaScreen> {
  final YogaService _yogaService = YogaService();
  List<YogaSession> _sessions = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadYogaSessions();
  }

  Future<void> _loadYogaSessions() async {
    // Load yoga sessions from yoga service (which integrates with yoga_engine)
    final sessions = await _yogaService.getAllSessions();
    setState(() {
      _sessions = sessions;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isLoading) {
      return Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                theme.colorScheme.primary.withAlpha(235),
                theme.colorScheme.secondary.withAlpha(15)
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: const Center(
            child: CircularProgressIndicator(color: Colors.white),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () async {
            final navigator = Navigator.of(context);
            final didPop = await navigator.maybePop();
            if (!didPop) {
              navigator.pushReplacement(
                  MaterialPageRoute(builder: (_) => HomeScreen()));
            }
          },
        ),
        title: const Text('Yoga'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: OfflineIndicator(),
          ),
        ],
      ),
      extendBodyBehindAppBar: true,
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary.withAlpha(235),
                    theme.colorScheme.secondary.withAlpha(15)
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Find your flow',
                          style: theme.textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 24,
                              color: Colors.white)),
                      const SizedBox(height: 6),
                      Text('Short sequences to move, breathe and reset',
                          style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 15)),
                      const SizedBox(height: 18),

                      // horizontal session cards
                      SizedBox(
                        height: 170,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _sessions.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(width: 12),
                          itemBuilder: (context, i) {
                            final session = _sessions[i];
                            return _YogaCard(
                              title: session.title,
                              minutes: session.duration.inMinutes,
                              subtitle: session.description,
                              difficulty: session.difficulty,
                              gradient: yogaGradient,
                              onTap: () => _openSessionSheet(context, session),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text('More classes',
                          style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 18,
                              color: Colors.white)),
                      const SizedBox(height: 8),

                      // list of longer classes
                      Expanded(
                        child: ListView(
                          children: [
                            const SizedBox(height: 6),
                            _ListClassTile(
                              icon: Icons.sports_gymnastics,
                              iconColor: const Color(0xFFFF6B6B),
                              title: 'Relax & Restore',
                              subtitle:
                                  'Slow, supported sequences ideal before bed.',
                              minutes: 20,
                              difficulty: YogaDifficulty.beginner,
                              gradient: yogaGradient,
                              onTap: () => _openSessionSheet(
                                  context,
                                  YogaSession(
                                    title: 'Relax & Restore',
                                    duration: const Duration(minutes: 20),
                                    description:
                                        'Slow, supported sequences ideal before bed.',
                                    difficulty: YogaDifficulty.beginner,
                                    poses: [
                                      YogaPose(
                                          name: 'Child Pose',
                                          duration:
                                              const Duration(seconds: 90)),
                                      YogaPose(
                                          name: 'Supported Bridge',
                                          duration:
                                              const Duration(seconds: 90)),
                                    ],
                                  )),
                            ),
                            Divider(color: Colors.white.withOpacity(0.2)),
                            _ListClassTile(
                              icon: Icons.accessibility_new,
                              iconColor: const Color(0xFFFF8E53),
                              title: 'Core Strength',
                              subtitle:
                                  'Focused core work to stabilize your practice.',
                              minutes: 25,
                              difficulty: YogaDifficulty.intermediate,
                              gradient: yogaGradient,
                              onTap: () => _openSessionSheet(
                                  context,
                                  YogaSession(
                                    title: 'Core Strength',
                                    duration: const Duration(minutes: 25),
                                    description:
                                        'Focused core work to stabilize your practice.',
                                    difficulty: YogaDifficulty.intermediate,
                                    poses: [
                                      YogaPose(
                                          name: 'Boat Pose',
                                          duration:
                                              const Duration(seconds: 60)),
                                      YogaPose(
                                          name: 'Plank',
                                          duration:
                                              const Duration(seconds: 90)),
                                    ],
                                  )),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openSessionSheet(BuildContext context, YogaSession session) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (c) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(session.title,
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                  ),
                  Chip(
                    label: Text(_getDifficultyText(session.difficulty)),
                    backgroundColor: _getDifficultyColor(session.difficulty),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.timer, size: 18),
                  const SizedBox(width: 4),
                  Text('${session.duration.inMinutes} min',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(width: 16),
                  const Icon(Icons.self_improvement, size: 18),
                  const SizedBox(width: 4),
                  Text('${session.poses.length} poses',
                      style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: 8),
              Text(session.description,
                  style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Start Session'),
                      style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12))),
                      onPressed: () {
                        Navigator.of(context).pop();
                        final postures = session.poses
                            .map((p) => {'name': p.name, 'desc': p.name})
                            .toList();
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (_) => YogaSessionScreen(
                                title: session.title,
                                minutes: session.duration.inMinutes,
                                postures: postures)));
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('Cancel'))
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        );
      },
    );
  }

  String _getDifficultyText(YogaDifficulty difficulty) {
    switch (difficulty) {
      case YogaDifficulty.beginner:
        return 'Beginner';
      case YogaDifficulty.intermediate:
        return 'Intermediate';
      case YogaDifficulty.advanced:
        return 'Advanced';
    }
  }

  Color _getDifficultyColor(YogaDifficulty difficulty) {
    switch (difficulty) {
      case YogaDifficulty.beginner:
        return Colors.green.withOpacity(0.2);
      case YogaDifficulty.intermediate:
        return Colors.orange.withOpacity(0.2);
      case YogaDifficulty.advanced:
        return Colors.red.withOpacity(0.2);
    }
  }
}

class _YogaCard extends StatelessWidget {
  final String title;
  final int minutes;
  final String subtitle;
  final YogaDifficulty difficulty;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _YogaCard({
    required this.title,
    required this.minutes,
    required this.subtitle,
    required this.difficulty,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 260,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: gradient.colors.last.withAlpha(31),
                blurRadius: 12,
                offset: const Offset(0, 8))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18)),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    _getDifficultyText(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Expanded(
                child: Text(subtitle,
                    style: const TextStyle(color: Colors.white70))),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('$minutes min',
                    style: const TextStyle(color: Colors.white70)),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                      color: Colors.white24, shape: BoxShape.circle),
                  child: const Icon(Icons.play_arrow, color: Colors.white),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  String _getDifficultyText() {
    switch (difficulty) {
      case YogaDifficulty.beginner:
        return 'BEGINNER';
      case YogaDifficulty.intermediate:
        return 'INTER';
      case YogaDifficulty.advanced:
        return 'ADVANCED';
    }
  }
}

class _ListClassTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final int minutes;
  final YogaDifficulty difficulty;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _ListClassTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.minutes,
    required this.difficulty,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      leading: CircleAvatar(
        backgroundColor: gradient.colors.first.withAlpha(36),
        child: Icon(icon, color: iconColor),
      ),
      title: Row(
        children: [
          Expanded(
            child: Text(title,
                style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: _getDifficultyColor(),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              _getDifficultyText(),
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      subtitle: Text(subtitle),
      trailing: Text('$minutes m',
          style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
  }

  String _getDifficultyText() {
    switch (difficulty) {
      case YogaDifficulty.beginner:
        return 'Beginner';
      case YogaDifficulty.intermediate:
        return 'Inter';
      case YogaDifficulty.advanced:
        return 'Advanced';
    }
  }

  Color _getDifficultyColor() {
    switch (difficulty) {
      case YogaDifficulty.beginner:
        return Colors.green.withOpacity(0.2);
      case YogaDifficulty.intermediate:
        return Colors.orange.withOpacity(0.2);
      case YogaDifficulty.advanced:
        return Colors.red.withOpacity(0.2);
    }
  }
}
