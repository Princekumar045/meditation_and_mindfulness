import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:just_audio/just_audio.dart';
import '../theme.dart';
import 'home_screen.dart';
import '../services/offline_storage_service.dart';
<<<<<<< HEAD
import '../services/health_integration_service.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
import '../widgets/offline_banner.dart';

class MeditationScreen extends StatefulWidget {
  const MeditationScreen({super.key});

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  final List<int> _durations = [5, 10, 15, 30]; // minutes
  int _selectedIndex = 1; // default 10 minutes
<<<<<<< HEAD
  String _selectedCategory = 'All'; // default category
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isRunning = false;
  // audio
  AudioPlayer? _audioPlayer;
<<<<<<< HEAD
  double _volume = 1.0; // Always full volume (100%)
  bool _showVolumeControl = false;
  Duration? _audioDuration;
  Duration? _audioPosition;
  String? _currentPlayingTrack;
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  // per-session audio mappings (title -> asset path as declared in pubspec.yaml)
  final Map<String, String> _sessionAssetPaths = {};
  // optional mapping from duration (minutes) to session title
  final Map<int, String> _durationToSessionTitle = {};

  @override
  void initState() {
    super.initState();
    _remainingSeconds = _durations[_selectedIndex] * 60;
    _audioPlayer = AudioPlayer();
<<<<<<< HEAD

    // Set initial volume
    _audioPlayer?.setVolume(_volume);

    // Listen to audio position for real-time updates
    _audioPlayer?.positionStream.listen((position) {
      if (mounted) {
        setState(() => _audioPosition = position);
      }
    });

    // Listen to audio duration
    _audioPlayer?.durationStream.listen((duration) {
      if (mounted) {
        setState(() => _audioDuration = duration);
      }
    });

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    // Map session titles to assets declared in pubspec.yaml
    // Make sure these asset files exist under assets/audio/ and are listed in pubspec.yaml
    _sessionAssetPaths['Morning Calm'] = 'assets/audio/morning_meditation.mp3';
    _sessionAssetPaths['Stress Relief'] =
        'assets/audio/stressRelief_meditation.mp3';
    _sessionAssetPaths['Deep Relaxation'] = 'assets/audio/deep_meditation.mp3';
    _sessionAssetPaths['Sleep Meditation'] =
        'assets/audio/sleep_meditation.mp3';

    // map durations to sessions so selecting a duration chip can also play audio
    _durationToSessionTitle[5] = 'Morning Calm';
    _durationToSessionTitle[10] = 'Stress Relief';
    _durationToSessionTitle[15] = 'Deep Relaxation';
    _durationToSessionTitle[30] = 'Sleep Meditation';
  }

<<<<<<< HEAD
  // Define meditation categories
  final List<String> _categories = [
    'All',
    'Stress Relief',
    'Sleep',
    'Focus',
    'Anxiety',
    'Morning',
    'Evening'
  ];

  // Define meditation sessions with categories
  final List<Map<String, dynamic>> _meditationSessions = [
    {
      'title': 'Morning Calm',
      'minutes': 5,
      'category': 'Morning',
      'description': 'Start your day with calm',
      'gradient': purpleBlueGradient,
    },
    {
      'title': 'Stress Relief',
      'minutes': 10,
      'category': 'Stress Relief',
      'description': 'Release tension and relax',
      'gradient': greenGradient,
    },
    {
      'title': 'Deep Relaxation',
      'minutes': 15,
      'category': 'Stress Relief',
      'description': 'Unwind deeply',
      'gradient': pinkGradient,
    },
    {
      'title': 'Sleep Meditation',
      'minutes': 30,
      'category': 'Sleep',
      'description': 'Prepare for restful sleep',
      'gradient': primaryGradient,
    },
    {
      'title': 'Focus Boost',
      'minutes': 10,
      'category': 'Focus',
      'description': 'Enhance concentration',
      'gradient': orangeGradient,
    },
    {
      'title': 'Anxiety Relief',
      'minutes': 15,
      'category': 'Anxiety',
      'description': 'Calm your worried mind',
      'gradient': purpleBlueGradient,
    },
    {
      'title': 'Evening Wind Down',
      'minutes': 20,
      'category': 'Evening',
      'description': 'Transition to rest',
      'gradient': pinkGradient,
    },
  ];

  List<Map<String, dynamic>> get _filteredSessions {
    if (_selectedCategory == 'All') {
      return _meditationSessions;
    }
    return _meditationSessions
        .where((session) => session['category'] == _selectedCategory)
        .toList();
  }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  @override
  void dispose() {
    _timer?.cancel();
    _audioPlayer?.dispose();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning) return;
    if (_remainingSeconds <= 0) {
      _resetTimer();
      return;
    }
    setState(() => _isRunning = true);
<<<<<<< HEAD

    // Start audio playback when timer starts
    if (_audioPlayer != null) {
      if (_currentPlayingTrack != null && _audioPlayer!.playing) {
        // Audio is already playing, just continue
        debugPrint('▶️ Audio already playing, continuing...');
      } else if (_currentPlayingTrack != null && !_audioPlayer!.playing) {
        // Track is selected but not playing yet - start it
        _playSessionAudio(_currentPlayingTrack!);
      } else if (_currentPlayingTrack == null) {
        // No track selected - use default based on duration
        final minutes = _durations[_selectedIndex];
        final title = _durationToSessionTitle[minutes];
        if (title != null) {
          _playSessionAudio(title);
        }
      }
    }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        t.cancel();
        _timer = null;
        if (mounted) {
          setState(() {
            _isRunning = false;
            _remainingSeconds = 0;
          });
        }
        _showSessionComplete();
        return;
      }
      if (mounted) {
        setState(() => _remainingSeconds -= 1);
      }
    });
  }

  void _pauseTimer() {
    if (!_isRunning) return;
    _timer?.cancel();
    _timer = null;
<<<<<<< HEAD
    // pause timer and audio playback with fade out effect
    try {
      _fadeOutAudio();
=======
    // pause timer and audio playback
    try {
      _audioPlayer?.pause();
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    } catch (e) {
      debugPrint('⚠️ Error pausing audio: $e');
    }
    if (mounted) {
      setState(() => _isRunning = false);
    }
  }

  void _resetTimer() {
    _timer?.cancel();
    _timer = null;
    if (mounted) {
      setState(() {
        _isRunning = false;
        _remainingSeconds = _durations[_selectedIndex] * 60;
      });
    }
    // stop any playing audio when timer is reset
    try {
      _stopAudio();
    } catch (e) {
      debugPrint('⚠️ Error stopping audio: $e');
    }
  }

<<<<<<< HEAD
  void _selectDuration(int index) {
=======
  void _selectDuration(int index, {bool playAudio = false}) {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    _timer?.cancel();
    _timer = null;
    setState(() {
      _selectedIndex = index;
      _isRunning = false;
      _remainingSeconds = _durations[_selectedIndex] * 60;
<<<<<<< HEAD
      // Clear current track so Start button will load fresh audio
      _currentPlayingTrack = null;
    });
=======
    });
    if (playAudio) {
      final minutes = _durations[index];
      final title = _durationToSessionTitle[minutes];
      if (title != null) {
        _playSessionAudio(title);
      }
    }
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

<<<<<<< HEAD
  String _formatAudioDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  double get _progress {
    final total = _durations[_selectedIndex] * 60;
    if (total == 0) return 0.0;
    return 1.0 - (_remainingSeconds / total);
  }

  Future<void> _showSessionComplete() async {
    if (!mounted) return;
<<<<<<< HEAD

    // Save the completed session to offline storage
    final completedMinutes = _durations[_selectedIndex];
    final sessionTimestamp = DateTime.now();
    try {
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: completedMinutes,
        timestamp: sessionTimestamp,
        sessionType: _durationToSessionTitle[completedMinutes],
      );
      debugPrint('✅ Meditation session saved: $completedMinutes minutes');

      // Sync to health platform if authorized
      final healthService = HealthIntegrationService();
      if (healthService.isAuthorized) {
        final synced = await healthService.syncMeditationSession(
          durationMinutes: completedMinutes,
          timestamp: sessionTimestamp,
          sessionType: _durationToSessionTitle[completedMinutes],
        );
        if (synced) {
          debugPrint('✅ Session synced to ${healthService.serviceName}');
        }
      }
    } catch (e) {
      debugPrint('❌ Error saving meditation session: $e');
    }

=======
    
    // Save the completed session to offline storage
    final completedMinutes = _durations[_selectedIndex];
    try {
      await OfflineStorageService.saveMeditationSession(
        durationMinutes: completedMinutes,
        timestamp: DateTime.now(),
        sessionType: _durationToSessionTitle[completedMinutes],
      );
      debugPrint('✅ Meditation session saved: $completedMinutes minutes');
    } catch (e) {
      debugPrint('❌ Error saving meditation session: $e');
    }
    
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    // stop session audio when completed
    // Capture a local reference to the BuildContext to avoid using the
    // State object's context across an async gap.
    final localContext = context;
    await _stopAudio();
<<<<<<< HEAD

=======
    
    // Get updated stats
    final totalMinutes = await OfflineStorageService.getTotalMeditationMinutes();
    final streak = await OfflineStorageService.getMeditationStreak();
    final totalSessions = (await OfflineStorageService.getMeditationSessions()).length;
    
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    // Schedule the dialog to show on the next frame to avoid using
    // the State's BuildContext across an async gap.
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      showDialog<void>(
        context: localContext,
        builder: (c) => AlertDialog(
          title: const Text('✨ Session Complete!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
<<<<<<< HEAD
              Text(
                  'Great job! You meditated for ${_durations[_selectedIndex]} minutes.'),
              const SizedBox(height: 12),
              const Text('💾 Session saved to your progress',
                  style: TextStyle(fontSize: 12, color: Colors.green)),
=======
              Text('Great job! You meditated for ${_durations[_selectedIndex]} minutes.'),
              const SizedBox(height: 12),
              const Text('💾 Session saved to your progress', 
                style: TextStyle(fontSize: 12, color: Colors.green)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(c).pop(),
              child: const Text('OK'),
            )
          ],
        ),
      );
    });
  }

  void _selectAndStartForTitle(int minutes, String? title) {
    final idx = _durations.indexOf(minutes);
    if (idx == -1) return;
    _selectDuration(idx);
<<<<<<< HEAD
    // Store the selected track but don't auto-start
    if (title != null) {
      setState(() => _currentPlayingTrack = title);
    }
    // Don't auto-start timer - user must click Start button
=======
    Future.delayed(const Duration(milliseconds: 120), () {
      _startTimer();
      if (title != null) _playSessionAudio(title);
    });
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }

  // Runtime file picking/attaching removed. Add audio files as assets in
  // pubspec.yaml and map session titles to asset paths in `_sessionAssetPaths`.

  Future<void> _playSessionAudio(String title) async {
    final assetPath = _sessionAssetPaths[title];
    if (assetPath == null) return; // nothing configured for this session
    // Capture messenger before any awaits so we don't use BuildContext
    // across async gaps.
    final messenger = ScaffoldMessenger.of(context);
    try {
      // stop any previous audio, load the asset and loop it for the session
      await _audioPlayer?.stop();
      await _audioPlayer?.setAsset(assetPath);
      await _audioPlayer?.setLoopMode(LoopMode.one);
<<<<<<< HEAD

      // Apply fade-in effect
      await _fadeInAudio();

      setState(() {
        _currentPlayingTrack = title;
      });
      debugPrint('✅ Audio playing: $assetPath (Track: $title)');
=======
      await _audioPlayer?.play();
      setState(() {});
      debugPrint('✅ Audio playing: $assetPath');
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    } catch (e) {
      debugPrint('❌ Audio loading error for $title: $e');
      // Show snackbar after the current frame to avoid async-context use.
      if (mounted) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          messenger.showSnackBar(const SnackBar(
<<<<<<< HEAD
            content:
                Text('Audio unavailable. Timer will continue without audio.'),
=======
            content: Text('Audio unavailable. Timer will continue without audio.'),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            duration: Duration(seconds: 2),
          ));
        });
      }
    }
  }

  Future<void> _stopAudio() async {
    try {
<<<<<<< HEAD
      await _fadeOutAudio();
      await _audioPlayer?.seek(Duration.zero);
      setState(() {
        _currentPlayingTrack = null;
        _audioPosition = null;
        _audioDuration = null;
      });
    } catch (_) {}
  }

  // Fade in audio for smooth start
  Future<void> _fadeInAudio() async {
    try {
      await _audioPlayer?.setVolume(0.0);
      await _audioPlayer?.play();

      // Gradually increase volume to full level
      const steps = 20;
      const delayMs = 50;
      for (var i = 0; i <= steps; i++) {
        if (!mounted || _audioPlayer == null) break;
        final vol = (1.0 * i / steps); // Always fade to full volume
        await _audioPlayer?.setVolume(vol);
        await Future.delayed(const Duration(milliseconds: delayMs));
      }
    } catch (e) {
      debugPrint('⚠️ Error during fade-in: $e');
    }
  }

  // Fade out audio for smooth stop
  Future<void> _fadeOutAudio() async {
    try {
      final currentVolume = await _audioPlayer?.volume ?? _volume;
      const steps = 15;
      const delayMs = 40;

      for (var i = steps; i >= 0; i--) {
        if (!mounted || _audioPlayer == null) break;
        final vol = (currentVolume * i / steps);
        await _audioPlayer?.setVolume(vol);
        await Future.delayed(const Duration(milliseconds: delayMs));
      }

      await _audioPlayer?.pause();
      await _audioPlayer?.setVolume(1.0); // Restore full volume for next play
    } catch (e) {
      debugPrint('⚠️ Error during fade-out: $e');
    }
  }

  // Update volume - always sets to full volume
  void _setVolume(double value) {
    setState(() => _volume = 1.0); // Always full volume
    _audioPlayer?.setVolume(1.0); // Always set to 100%
  }

  // Helper method to build information items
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
          child: Icon(
            icon,
            size: 16,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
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
=======
      await _audioPlayer?.pause();
      await _audioPlayer?.seek(Duration.zero);
      setState(() {});
    } catch (_) {}
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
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
            // Try to pop first. Avoid using BuildContext across the await by
            // capturing the NavigatorState before awaiting.
            final navigator = Navigator.of(context);
            final didPop = await navigator.maybePop();
            if (!didPop) {
              // Fallback: replace with Home screen so user lands on app home
<<<<<<< HEAD
              navigator.pushReplacement(
                  MaterialPageRoute(builder: (_) => HomeScreen()));
=======
              navigator.pushReplacement(MaterialPageRoute(builder: (_) => HomeScreen()));
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            }
          },
        ),
        title: const Text('Meditation'),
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
                child: LayoutBuilder(builder: (context, constraints) {
                  final maxWidth = constraints.maxWidth;
                  final circleSize = (maxWidth * 0.62).clamp(140.0, 260.0);

                  return SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: ConstrainedBox(
<<<<<<< HEAD
                      constraints:
                          BoxConstraints(minHeight: constraints.maxHeight),
=======
                      constraints: BoxConstraints(minHeight: constraints.maxHeight),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          20,
                          12,
                          20,
                          16 + MediaQuery.of(context).padding.bottom,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Text(
                                'Focus on your breath',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
<<<<<<< HEAD
                            const SizedBox(height: 16),

                            // Meditation Information Section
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
                                      Icon(
                                        Icons.info_outline,
                                        color: Colors.white,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'Why Meditation?',
                                        style: theme.textTheme.titleSmall?.copyWith(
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
                                    'Who needs it?',
                                    'Anyone seeking peace, stress relief, better focus, or improved sleep. Perfect for beginners and experienced practitioners.',
                                  ),
                                  const SizedBox(height: 10),
                                  _buildInfoItem(
                                    context,
                                    Icons.self_improvement,
                                    'How to meditate?',
                                    '1. Find a quiet space\n2. Sit comfortably\n3. Close your eyes\n4. Focus on your breath\n5. Let thoughts pass without judgment',
                                  ),
                                  const SizedBox(height: 10),
                                  _buildInfoItem(
                                    context,
                                    Icons.star_outline,
                                    'Benefits',
                                    'Reduces stress, improves concentration, enhances emotional well-being, and promotes better sleep quality.',
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
=======
                            const SizedBox(height: 12),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

                            // circular progress area
                            Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    width: circleSize,
                                    height: circleSize,
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        CircularProgressIndicator(
                                          value: _progress,
                                          strokeWidth: circleSize * 0.06,
                                          color: theme.colorScheme.onPrimary,
<<<<<<< HEAD
                                          backgroundColor: theme.colorScheme
                                              .surfaceContainerHighest,
                                        ),
                                        // solid squircle for time display (stronger/darker, no blur)
                                        Container(
                                          width: circleSize * 0.72,
                                          height: circleSize * 0.72,
                                          decoration: BoxDecoration(
                                            color: theme.colorScheme.surface,
                                            borderRadius:
                                                BorderRadius.circular(26),
                                            boxShadow: [
                                              BoxShadow(
                                                color:
                                                    Colors.black.withAlpha(31),
                                                blurRadius: 12,
                                                offset: const Offset(0, 8),
                                              )
                                            ],
                                          ),
                                          child: Center(
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  _formatTime(
                                                      _remainingSeconds),
                                                  style: TextStyle(
                                                      color: theme.colorScheme
                                                          .onSurface,
                                                      fontSize: 28,
                                                      fontWeight:
                                                          FontWeight.w800),
                                                ),
                                                const SizedBox(height: 8),
                                                Text(
                                                  '${_durations[_selectedIndex]} min',
                                                  style: TextStyle(
                                                      color: theme
                                                          .colorScheme.onSurface
                                                          .withAlpha(230),
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w600),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 10),
=======
                                          backgroundColor:
                                            theme.colorScheme.surfaceContainerHighest,
                                        ),
                                        // solid squircle for time display (stronger/darker, no blur)
                                        Container(
                                    width: circleSize * 0.72,
                                    height: circleSize * 0.72,
                                    decoration: BoxDecoration(
                                      color: theme.colorScheme.surface,
                                      borderRadius: BorderRadius.circular(26),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withAlpha(31),
                                          blurRadius: 12,
                                          offset: const Offset(0, 8),
                                        )
                                      ],
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            _formatTime(_remainingSeconds),
                                            style: TextStyle(
                                                color:
                                                    theme.colorScheme.onSurface,
                                                fontSize: 28,
                                                fontWeight: FontWeight.w800),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            '${_durations[_selectedIndex]} min',
                                            style: TextStyle(
                        color: theme
                          .colorScheme.onSurface
                          .withAlpha(230),
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 10),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9

                                  // control buttons
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      ElevatedButton.icon(
<<<<<<< HEAD
                                        onPressed: _isRunning
                                            ? _pauseTimer
                                            : _startTimer,
                                        icon: Icon(_isRunning
                                            ? Icons.pause
                                            : Icons.play_arrow),
                                        label: Text(
                                            _isRunning ? 'Pause' : 'Start'),
=======
                                        onPressed:
                                            _isRunning ? _pauseTimer : _startTimer,
                                        icon: Icon(_isRunning
                                            ? Icons.pause
                                            : Icons.play_arrow),
                                        label: Text(_isRunning ? 'Pause' : 'Start'),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                        style: ElevatedButton.styleFrom(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 18, vertical: 12),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12)),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      OutlinedButton.icon(
                                        onPressed: _resetTimer,
                                        icon: const Icon(Icons.replay),
                                        label: const Text('Reset'),
                                        style: OutlinedButton.styleFrom(
                                          side: BorderSide(
                                              color: theme.colorScheme.outline),
                                          foregroundColor:
                                              theme.colorScheme.onSurface,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 10),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(14)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),

<<<<<<< HEAD
                            // Enhanced Audio Controls
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withAlpha(20),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withAlpha(31),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Icon(
                                            _audioPlayer != null &&
                                                    _audioPlayer!.playing
                                                ? Icons.music_note
                                                : Icons.music_off,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            _currentPlayingTrack ?? 'No audio',
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          _showVolumeControl
                                              ? Icons.volume_up
                                              : Icons.volume_down,
                                          color: Colors.white,
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            _showVolumeControl =
                                                !_showVolumeControl;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                  if (_audioPlayer != null &&
                                      _audioPlayer!.playing) ...[
                                    const SizedBox(height: 8),
                                    // Audio progress bar
                                    Row(
                                      children: [
                                        Text(
                                          _formatAudioDuration(
                                              _audioPosition ?? Duration.zero),
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: Colors.white70,
                                          ),
                                        ),
                                        Expanded(
                                          child: Slider(
                                            value: _audioPosition?.inSeconds
                                                    .toDouble() ??
                                                0.0,
                                            max: (_audioDuration?.inSeconds
                                                    .toDouble() ??
                                                1.0),
                                            onChanged: (value) {
                                              _audioPlayer?.seek(Duration(
                                                  seconds: value.toInt()));
                                            },
                                            activeColor: Colors.white,
                                            inactiveColor:
                                                Colors.white.withAlpha(51),
                                          ),
                                        ),
                                        Text(
                                          _formatAudioDuration(
                                              _audioDuration ?? Duration.zero),
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: Colors.white70,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                  // Volume control slider
                                  if (_showVolumeControl) ...[
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        const Icon(Icons.volume_down,
                                            color: Colors.white70, size: 20),
                                        Expanded(
                                          child: Slider(
                                            value: 1.0, // Always full volume
                                            min: 0.0,
                                            max: 1.0,
                                            divisions: 20,
                                            label: '100%', // Always show 100%
                                            onChanged:
                                                _setVolume, // Will always set to full
                                            activeColor: Colors.white,
                                            inactiveColor:
                                                Colors.white.withAlpha(51),
                                          ),
                                        ),
                                        const Icon(Icons.volume_up,
                                            color: Colors.white, size: 20),
                                      ],
                                    ),
                                  ],
                                ],
                              ),
                            ),

                            const SizedBox(height: 18),

                            // Meditation Categories
                            Text('Categories',
                                style: theme.textTheme.titleSmall?.copyWith(
                                    color: Colors.white.withAlpha(242),
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 8),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children:
                                    List.generate(_categories.length, (i) {
                                  final category = _categories[i];
                                  final selected =
                                      category == _selectedCategory;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 8),
                                    child: _CategoryChip(
                                      label: category,
                                      selected: selected,
                                      onTap: () {
                                        setState(() {
                                          _selectedCategory = category;
                                        });
                                      },
                                    ),
                                  );
                                }),
                              ),
                            ),

                            const SizedBox(height: 18),

                            // duration selector chips (modern rounded-rect style)
                            Text('Duration',
                                style: theme.textTheme.titleSmall?.copyWith(
                                    color: Colors.white.withAlpha(242),
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 8),
=======
                            // session audio is configured via assets in pubspec.yaml
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 6),
                              child: Text(
                                _audioPlayer != null &&
                                        _audioPlayer!.playing &&
                                        _audioPlayer!.sequence != null
                                    ? 'Playing session audio...'
                                    : 'No session audio playing',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: Colors.white70,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),

                                  const SizedBox(height: 18),

                            // duration selector chips (modern rounded-rect style)
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              physics: const BouncingScrollPhysics(),
                              child: Row(
                                children: List.generate(_durations.length, (i) {
                                  final selected = i == _selectedIndex;
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 10),
                                    child: _DurationChip(
                                      label: '${_durations[i]}m',
                                      selected: selected,
<<<<<<< HEAD
                                      onTap: () => _selectDuration(i),
=======
                                      onTap: () =>
                                          _selectDuration(i, playAudio: true),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                                    ),
                                  );
                                }),
                              ),
                            ),

                            const SizedBox(height: 18),

                            // recommended sessions
<<<<<<< HEAD
                            Text(
                                _selectedCategory == 'All'
                                    ? 'Recommended'
                                    : '$_selectedCategory Sessions',
                                style: theme.textTheme.titleSmall?.copyWith(
                                    color: Colors.white.withAlpha(242),
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 8),
                            _filteredSessions.isEmpty
                                ? Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Text(
                                        'No sessions in this category',
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                          color: Colors.white.withAlpha(179),
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox(
                                    height: 140,
                                    child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      physics: const BouncingScrollPhysics(),
                                      itemCount: _filteredSessions.length,
                                      itemBuilder: (context, index) {
                                        final session =
                                            _filteredSessions[index];
                                        return _SmallSessionCard(
                                          title: session['title'] as String,
                                          minutes: session['minutes'] as int,
                                          description:
                                              session['description'] as String,
                                          gradient: session['gradient']
                                              as LinearGradient,
                                          onTap: () => _selectAndStartForTitle(
                                            session['minutes'] as int,
                                            session['title'] as String,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
=======
                            Text('Recommended',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: Colors.white.withAlpha(242),
                                  fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 8),
                            SizedBox(
                              height: 120,
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                physics: const BouncingScrollPhysics(),
                                children: [
                                  _SmallSessionCard(
                                      title: 'Morning Calm',
                                      minutes: 5,
                                      gradient: purpleBlueGradient,
                                      onTap: () =>
                                          _selectAndStartForTitle(5, 'Morning Calm')),
                                  _SmallSessionCard(
                                      title: 'Stress Relief',
                                      minutes: 10,
                                      gradient: greenGradient,
                                      onTap: () => _selectAndStartForTitle(
                                          10, 'Stress Relief')),
                                  _SmallSessionCard(
                                      title: 'Deep Relaxation',
                                      minutes: 15,
                                      gradient: pinkGradient,
                                      onTap: () => _selectAndStartForTitle(
                                          15, 'Deep Relaxation')),
                                  _SmallSessionCard(
                                      title: 'Sleep Meditation',
                                      minutes: 30,
                                      gradient: primaryGradient,
                                      onTap: () => _selectAndStartForTitle(
                                          30, 'Sleep Meditation')),
                                ],
                              ),
                            ),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DurationChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _DurationChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: const BoxConstraints(minWidth: 64),
        decoration: BoxDecoration(
          gradient: selected ? primaryGradient : null,
          color: selected ? null : Colors.white.withAlpha(15),
          borderRadius: BorderRadius.circular(12),
<<<<<<< HEAD
          border:
              selected ? null : Border.all(color: Colors.white.withAlpha(31)),
=======
          border: selected
              ? null
              : Border.all(color: Colors.white.withAlpha(31)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withAlpha(31),
                    blurRadius: 8,
                    offset: const Offset(0, 6),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected)
              Icon(Icons.check, size: 16, color: theme.colorScheme.onPrimary)
            else
              const SizedBox(width: 16),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: selected
                    ? theme.colorScheme.onPrimary
                    : theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SmallSessionCard extends StatelessWidget {
  final String title;
  final int minutes;
<<<<<<< HEAD
  final String description;
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  final LinearGradient gradient;
  final VoidCallback onTap;
  const _SmallSessionCard({
    required this.title,
    required this.minutes,
<<<<<<< HEAD
    required this.description,
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Stack(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 200,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: gradient,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: gradient.colors.last.withAlpha(31),
                    blurRadius: 14,
                    offset: const Offset(0, 8),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
<<<<<<< HEAD
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 16)),
                  const SizedBox(height: 6),
                  Text(description,
                      style: const TextStyle(
                          color: Colors.white70, fontSize: 12, height: 1.3),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis),
=======
                children: [
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w700)),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                  const Spacer(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('$minutes min',
<<<<<<< HEAD
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600)),
                      const Icon(Icons.play_arrow,
                          color: Colors.white, size: 20)
=======
                          style: const TextStyle(color: Colors.white70)),
                      const Icon(Icons.play_arrow, color: Colors.white)
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
                    ],
                  )
                ],
              ),
            ),
          ),
          const SizedBox.shrink(),
        ],
      ),
    );
  }
}
<<<<<<< HEAD

// Category chip widget
class _CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: selected ? purpleBlueGradient : null,
          color: selected ? null : Colors.white.withAlpha(20),
          borderRadius: BorderRadius.circular(20),
          border: selected
              ? null
              : Border.all(color: Colors.white.withAlpha(51), width: 1),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white.withAlpha(230),
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
