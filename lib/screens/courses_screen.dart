import 'package:flutter/material.dart';
import '../theme.dart';
import 'home_screen.dart';
import '../widgets/offline_banner.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final Map<String, Set<int>> _completedLessons = {};

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    // Load completed lessons from storage
    // This is a placeholder - you'd implement actual storage
    setState(() {
      // Example: _completedLessons['Mindfulness Basics'] = {0, 1, 2};
    });
  }

  final List<Map<String, dynamic>> _courses = [
    {
      'title': 'Mindfulness Basics',
      'instructor': 'Dr. Sarah Williams',
      'totalLessons': 7,
      'totalDuration': '2 hours',
      'description':
          'Learn the fundamentals of mindfulness meditation and establish a daily practice.',
      'gradient': purpleBlueGradient,
      'difficulty': 'Beginner',
      'lessons': [
        {
          'title': 'Introduction to Mindfulness',
          'duration': '15 min',
          'type': 'Video'
        },
        {'title': 'Breath Awareness', 'duration': '12 min', 'type': 'Practice'},
        {
          'title': 'Body Scan Meditation',
          'duration': '20 min',
          'type': 'Practice'
        },
        {'title': 'Mindful Eating', 'duration': '18 min', 'type': 'Video'},
        {
          'title': 'Walking Meditation',
          'duration': '15 min',
          'type': 'Practice'
        },
        {
          'title': 'Dealing with Thoughts',
          'duration': '20 min',
          'type': 'Video'
        },
        {
          'title': 'Daily Practice Routine',
          'duration': '25 min',
          'type': 'Practice'
        },
      ],
    },
    {
      'title': 'Stress Management',
      'instructor': 'Michael Chen',
      'totalLessons': 5,
      'totalDuration': '90 min',
      'description':
          'Develop effective techniques to manage stress and maintain calm in challenging situations.',
      'gradient': greenGradient,
      'difficulty': 'Intermediate',
      'lessons': [
        {
          'title': 'Understanding Stress',
          'duration': '15 min',
          'type': 'Video'
        },
        {'title': 'Breath Control', 'duration': '18 min', 'type': 'Practice'},
        {
          'title': 'Progressive Relaxation',
          'duration': '20 min',
          'type': 'Practice'
        },
        {'title': 'Mindful Response', 'duration': '22 min', 'type': 'Video'},
        {
          'title': 'Daily Stress Relief',
          'duration': '15 min',
          'type': 'Practice'
        },
      ],
    },
    {
      'title': 'Better Sleep',
      'instructor': 'Emily Roberts',
      'totalLessons': 6,
      'totalDuration': '2.5 hours',
      'description':
          'Create healthy sleep habits and learn techniques for deep, restorative rest.',
      'gradient': pinkGradient,
      'difficulty': 'Beginner',
      'lessons': [
        {'title': 'Sleep Science', 'duration': '20 min', 'type': 'Video'},
        {
          'title': 'Evening Wind Down',
          'duration': '25 min',
          'type': 'Practice'
        },
        {'title': 'Body Relaxation', 'duration': '30 min', 'type': 'Practice'},
        {'title': 'Sleep Meditation', 'duration': '35 min', 'type': 'Practice'},
        {
          'title': 'Managing Sleep Anxiety',
          'duration': '18 min',
          'type': 'Video'
        },
        {
          'title': 'Creating Sleep Rituals',
          'duration': '22 min',
          'type': 'Video'
        },
      ],
    },
    {
      'title': 'Focus & Productivity',
      'instructor': 'David Kumar',
      'totalLessons': 5,
      'totalDuration': '1.5 hours',
      'description':
          'Enhance concentration, reduce distractions, and boost your productivity mindfully.',
      'gradient': orangeGradient,
      'difficulty': 'Intermediate',
      'lessons': [
        {'title': 'Attention Training', 'duration': '15 min', 'type': 'Video'},
        {
          'title': 'Single-Point Focus',
          'duration': '20 min',
          'type': 'Practice'
        },
        {
          'title': 'Managing Distractions',
          'duration': '18 min',
          'type': 'Video'
        },
        {'title': 'Flow State', 'duration': '22 min', 'type': 'Practice'},
        {'title': 'Productive Breaks', 'duration': '15 min', 'type': 'Video'},
      ],
    },
  ];

  void _toggleLessonComplete(String courseTitle, int lessonIndex) {
    setState(() {
      _completedLessons[courseTitle] ??= {};
      if (_completedLessons[courseTitle]!.contains(lessonIndex)) {
        _completedLessons[courseTitle]!.remove(lessonIndex);
      } else {
        _completedLessons[courseTitle]!.add(lessonIndex);
      }
    });
    // Save to storage
  }

  double _getCourseProgress(String courseTitle, int totalLessons) {
    final completed = _completedLessons[courseTitle]?.length ?? 0;
    return completed / totalLessons;
  }

  void _showCourseDetails(Map<String, dynamic> course) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) {
          final courseTitle = course['title'] as String;
          final lessons = course['lessons'] as List<Map<String, dynamic>>;
          final totalLessons = lessons.length;
          final progress = _getCourseProgress(courseTitle, totalLessons);
          final completedCount = _completedLessons[courseTitle]?.length ?? 0;

          return Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                // Handle bar
                Container(
                  margin: const EdgeInsets.only(top: 12, bottom: 8),
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Course header
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(20),
                    children: [
                      Text(
                        courseTitle,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'by ${course['instructor']}',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          _InfoChip(
                            icon: Icons.school,
                            label: course['difficulty'] as String,
                          ),
                          const SizedBox(width: 8),
                          _InfoChip(
                            icon: Icons.access_time,
                            label: course['totalDuration'] as String,
                          ),
                          const SizedBox(width: 8),
                          _InfoChip(
                            icon: Icons.list,
                            label: '${course['totalLessons']} lessons',
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        course['description'] as String,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 20),
                      // Progress
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Progress',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          Text(
                            '$completedCount / $totalLessons',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        'Lessons',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 12),
                      // Lessons list
                      ...List.generate(lessons.length, (index) {
                        final lesson = lessons[index];
                        final isCompleted =
                            _completedLessons[courseTitle]?.contains(index) ??
                                false;

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey[300]!),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: ListTile(
                              leading: Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? Colors.green
                                      : Colors.grey[300],
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: isCompleted
                                      ? const Icon(Icons.check,
                                          color: Colors.white, size: 20)
                                      : Text(
                                          '${index + 1}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                ),
                              ),
                              title: Text(
                                lesson['title'] as String,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(
                                '${lesson['type']} • ${lesson['duration']}',
                              ),
                              trailing: IconButton(
                                icon: Icon(
                                  isCompleted
                                      ? Icons.check_circle
                                      : Icons.circle_outlined,
                                  color: isCompleted ? Colors.green : null,
                                ),
                                onPressed: () {
                                  _toggleLessonComplete(courseTitle, index);
                                  // Refresh the dialog
                                  Navigator.pop(context);
                                  _showCourseDetails(course);
                                },
                              ),
                              onTap: () {
                                // Start lesson
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content:
                                        Text('Starting: ${lesson['title']}'),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back',
          onPressed: () async {
            final navigator = Navigator.of(context);
            final didPop = await navigator.maybePop();
            if (!didPop) {
              navigator.pushReplacement(
                  MaterialPageRoute(builder: (_) => const HomeScreen()));
            }
          },
        ),
        title: const Text('Guided Courses'),
        centerTitle: true,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 8.0),
            child: OfflineIndicator(),
          ),
        ],
      ),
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
                child: Column(
                  children: [
                    // Header section
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Icon(Icons.school,
                              size: 64, color: Colors.white.withOpacity(0.9)),
                          const SizedBox(height: 12),
                          Text(
                            'Guided Courses',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Structured learning paths for deeper practice',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.8),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    // Courses list
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _courses.length,
                        itemBuilder: (context, index) {
                          final course = _courses[index];
                          final courseTitle = course['title'] as String;
                          final totalLessons = course['totalLessons'] as int;
                          final progress =
                              _getCourseProgress(courseTitle, totalLessons);
                          final completedCount =
                              _completedLessons[courseTitle]?.length ?? 0;

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: course['gradient'] as LinearGradient,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () => _showCourseDetails(course),
                                  borderRadius: BorderRadius.circular(16),
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    courseTitle,
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 20,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Text(
                                                    course['instructor']
                                                        as String,
                                                    style: TextStyle(
                                                      color: Colors.white
                                                          .withOpacity(0.9),
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 6),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withOpacity(0.2),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Text(
                                                course['difficulty'] as String,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          course['description'] as String,
                                          style: TextStyle(
                                            color:
                                                Colors.white.withOpacity(0.85),
                                            fontSize: 14,
                                            height: 1.4,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 16),
                                        Row(
                                          children: [
                                            Icon(Icons.access_time,
                                                color: Colors.white, size: 16),
                                            const SizedBox(width: 4),
                                            Text(
                                              course['totalDuration'] as String,
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                            const SizedBox(width: 16),
                                            Icon(Icons.list,
                                                color: Colors.white, size: 16),
                                            const SizedBox(width: 4),
                                            Text(
                                              '$totalLessons lessons',
                                              style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 13),
                                            ),
                                          ],
                                        ),
                                        if (progress > 0) ...[
                                          const SizedBox(height: 12),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  const Text(
                                                    'Progress',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Text(
                                                    '$completedCount / $totalLessons',
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 6),
                                              ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                                child: LinearProgressIndicator(
                                                  value: progress,
                                                  minHeight: 6,
                                                  backgroundColor: Colors.white
                                                      .withOpacity(0.3),
                                                  valueColor:
                                                      const AlwaysStoppedAnimation<
                                                          Color>(Colors.white),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.grey[700]),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
