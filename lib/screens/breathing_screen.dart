import 'dart:async';

import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/offline_banner.dart';

class BreathingScreen extends StatefulWidget {
  const BreathingScreen({super.key});

  @override
  State<BreathingScreen> createState() => _BreathingScreenState();
}

class _BreathingScreenState extends State<BreathingScreen>
    with SingleTickerProviderStateMixin {
  final List<Map<String, dynamic>> _exercises = [
    {
      'title': 'Box Breathing',
      'subtitle': '4-4-4-4 • Stress Relief',
      'description':
          'Equal breathing for balance. Breathe in for 4, hold for 4, out for 4, hold for 4.',
      'inhale': 4,
      'hold1': 4,
      'exhale': 4,
      'hold2': 4,
      'cycles': 4,
      'icon': Icons.crop_square,
      'gradient': primaryGradient,
    },
    {
      'title': '4-7-8 Breathing',
      'subtitle': '4-7-8 • Sleep & Calm',
      'description':
          'Dr. Weil\'s technique for deep relaxation. Inhale for 4, hold for 7, exhale slowly for 8.',
      'inhale': 4,
      'hold1': 7,
      'exhale': 8,
      'hold2': 0,
      'cycles': 4,
      'icon': Icons.bedtime,
      'gradient': purpleBlueGradient,
    },
    {
      'title': 'Deep Breathing',
      'subtitle': '4-0-6-0 • Quick Calm',
      'description':
          'Simple and effective. Breathe in deeply for 4 seconds, exhale slowly for 6 seconds.',
      'inhale': 4,
      'hold1': 0,
      'exhale': 6,
      'hold2': 0,
      'cycles': 5,
      'icon': Icons.air,
      'gradient': greenGradient,
    },
    {
      'title': 'Energizing Breath',
      'subtitle': '2-0-2-0 • Energy Boost',
      'description':
          'Quick breathing to energize. Short, controlled breaths to increase alertness.',
      'inhale': 2,
      'hold1': 0,
      'exhale': 2,
      'hold2': 0,
      'cycles': 10,
      'icon': Icons.flash_on,
      'gradient': orangeGradient,
    },
  ];

  Map<String, dynamic>? _selectedExercise;
  bool _isRunning = false;
  int _currentCycle = 0;
  String _currentPhase = 'Ready';
  int _phaseSecondsLeft = 0;
  Timer? _timer;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  void _startExercise(Map<String, dynamic> exercise) {
    setState(() {
      _selectedExercise = exercise;
      _isRunning = true;
      _currentCycle = 1;
      _currentPhase = 'Inhale';
      _phaseSecondsLeft = exercise['inhale'] as int;
    });

    // Setup and start animation
    _animationController.duration =
        Duration(seconds: exercise['inhale'] as int);
    _animationController.reset();
    _animationController.forward();

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        _phaseSecondsLeft--;
      });

      if (_phaseSecondsLeft <= 0) {
        _nextPhase();
      }
    });
  }

  void _nextPhase() {
    if (_selectedExercise == null) return;

    final inhale = _selectedExercise!['inhale'] as int;
    final hold1 = _selectedExercise!['hold1'] as int;
    final exhale = _selectedExercise!['exhale'] as int;
    final hold2 = _selectedExercise!['hold2'] as int;

    if (_currentPhase == 'Inhale') {
      if (hold1 > 0) {
        setState(() {
          _currentPhase = 'Hold In';
          _phaseSecondsLeft = hold1;
        });
        _animationController.stop();
        _animationController.value = 1.0; // Keep at expanded state
      } else {
        setState(() {
          _currentPhase = 'Exhale';
          _phaseSecondsLeft = exhale;
        });
        _animationController.duration = Duration(seconds: exhale);
        _animationController.reverse(from: 1.0);
      }
    } else if (_currentPhase == 'Hold In') {
      // After hold following inhale, start exhale
      setState(() {
        _currentPhase = 'Exhale';
        _phaseSecondsLeft = exhale;
      });
      _animationController.duration = Duration(seconds: exhale);
      _animationController.reverse(from: 1.0);
    } else if (_currentPhase == 'Exhale') {
      if (hold2 > 0) {
        setState(() {
          _currentPhase = 'Hold Out';
          _phaseSecondsLeft = hold2;
        });
        _animationController.stop();
        _animationController.value = 0.0; // Keep at contracted state
      } else {
        _completeCycle(inhale);
      }
    } else if (_currentPhase == 'Hold Out') {
      // After hold following exhale, start new cycle
      _completeCycle(inhale);
    }
  }

  void _completeCycle(int inhale) {
    final totalCycles = _selectedExercise!['cycles'] as int;
    if (_currentCycle >= totalCycles) {
      _stopExercise(completed: true);
    } else {
      setState(() {
        _currentCycle++;
        _currentPhase = 'Inhale';
        _phaseSecondsLeft = inhale;
      });
      // Reset and restart animation for new cycle
      _animationController.duration = Duration(seconds: inhale);
      _animationController.reset();
      _animationController.forward();
    }
  }

  void _stopExercise({bool completed = false}) {
    _timer?.cancel();
    _animationController.stop();
    _animationController.reset();

    setState(() {
      _isRunning = false;
      _currentCycle = 0;
      _currentPhase = completed ? 'Complete!' : 'Ready';
      _phaseSecondsLeft = 0;
    });

    if (completed) {
      _showCompletionDialog();
    }
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text(
          '✨ Breathing Complete!',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Great job! You completed the ${_selectedExercise!['title']} session.',
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Notice how you feel. 🌬️',
              style: TextStyle(
                fontSize: 14,
                color: Colors.green,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(c).pop();
              setState(() => _selectedExercise = null);
            },
            child: const Text('Done'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(c).pop();
              if (_selectedExercise != null) {
                _startExercise(_selectedExercise!);
              }
            },
            child: const Text('Repeat'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(BuildContext context, IconData icon, String title, String description) {
    final theme = Theme.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(31),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: Colors.white),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: Colors.white.withAlpha(204),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_selectedExercise != null && _isRunning) {
      return _buildExerciseView(theme);
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text('Breathing Exercises'),
        centerTitle: true,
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
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 60),
                        Center(
                          child: Text(
                            'Find Your Breath',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Center(
                          child: Text(
                            'Choose a breathing technique',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(25),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: Colors.white.withAlpha(51),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.info_outline, color: Colors.white, size: 18),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Why Breathing Exercises?',
                                    style: theme.textTheme.titleMedium?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              _buildInfoItem(
                                context,
                                Icons.person_outline,
                                'Who needs it:',
                                'Anyone experiencing stress, anxiety, or seeking to improve focus, energy levels, or sleep quality. Perfect for quick calm or energy boost.',
                              ),
                              const SizedBox(height: 12),
                              _buildInfoItem(
                                context,
                                Icons.air,
                                'How to practice:',
                                '1. Find a comfortable position\n2. Choose a technique\n3. Follow the visual guide\n4. Breathe through your nose\n5. Focus on the rhythm',
                              ),
                              const SizedBox(height: 12),
                              _buildInfoItem(
                                context,
                                Icons.star_outline,
                                'Benefits:',
                                'Instantly reduces stress, lowers blood pressure, improves focus and mental clarity, boosts energy, and promotes better sleep.',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        ..._exercises.map((exercise) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: _BreathingExerciseCard(
                              exercise: exercise,
                              onStart: () => _startExercise(exercise),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseView(ThemeData theme) {
    final progress =
        (_currentCycle - 1) / (_selectedExercise!['cycles'] as int);

    return Scaffold(
      body: Column(
        children: [
          const OfflineBanner(),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                gradient: (_selectedExercise!['gradient'] as LinearGradient),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // Header
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.close, color: Colors.white),
                            onPressed: () => _stopExercise(),
                          ),
                          Text(
                            _selectedExercise!['title'],
                            style: theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 48),
                        ],
                      ),
                    ),

                    // Cycle counter
                    Text(
                      'Cycle $_currentCycle of ${_selectedExercise!['cycles']}',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Progress bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.white.withAlpha(51),
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),

                    const Spacer(),

                    // Breathing animation circle
                    AnimatedBuilder(
                      animation: _animationController,
                      builder: (context, child) {
                        double scale;
                        if (_currentPhase == 'Inhale') {
                          // Expanding during inhale
                          scale = 0.6 + (_animationController.value * 0.4);
                        } else if (_currentPhase == 'Exhale') {
                          // Contracting during exhale
                          scale = 1.0 - (_animationController.value * 0.4);
                        } else if (_currentPhase == 'Hold In') {
                          // Hold after inhale - stay expanded
                          scale = 1.0;
                        } else if (_currentPhase == 'Hold Out') {
                          // Hold after exhale - stay contracted
                          scale = 0.6;
                        } else {
                          // Default state
                          scale = 0.6;
                        }

                        return Transform.scale(
                          scale: scale,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withAlpha(77),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.white.withAlpha(51),
                                  blurRadius: 40,
                                  spreadRadius: 10,
                                ),
                              ],
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    _currentPhase.startsWith('Hold') ? 'Hold' : _currentPhase,
                                    style:
                                        theme.textTheme.headlineSmall?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    '$_phaseSecondsLeft',
                                    style:
                                        theme.textTheme.displayLarge?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w300,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    const Spacer(),

                    // Instructions
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Text(
                        _getPhaseInstruction(),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: Colors.white,
                          height: 1.5,
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Stop button
                    Padding(
                      padding: const EdgeInsets.only(bottom: 40),
                      child: OutlinedButton(
                        onPressed: () => _stopExercise(),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white, width: 2),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text('Stop'),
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

  String _getPhaseInstruction() {
    switch (_currentPhase) {
      case 'Inhale':
        return 'Breathe in slowly through your nose...';
      case 'Hold In':
      case 'Hold Out':
        return 'Hold your breath gently...';
      case 'Exhale':
        return 'Breathe out slowly through your mouth...';
      case 'Complete!':
        return 'Well done! Take a moment to notice how you feel.';
      default:
        return 'Get ready to begin...';
    }
  }
}

class _BreathingExerciseCard extends StatelessWidget {
  final Map<String, dynamic> exercise;
  final VoidCallback onStart;

  const _BreathingExerciseCard({
    required this.exercise,
    required this.onStart,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradient = exercise['gradient'] as LinearGradient;

    return InkWell(
      onTap: onStart,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradient.colors.first.withAlpha(77),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white.withAlpha(51),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                exercise['icon'] as IconData,
                color: Colors.white,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exercise['title'],
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    exercise['subtitle'],
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exercise['description'],
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white.withAlpha(204),
                      fontSize: 12,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.play_circle_filled,
              color: Colors.white,
              size: 40,
            ),
          ],
        ),
      ),
    );
  }
}
