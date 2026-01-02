import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../theme.dart';
import 'home_screen.dart';
import '../widgets/offline_banner.dart';

class SleepStoriesScreen extends StatefulWidget {
  const SleepStoriesScreen({super.key});

  @override
  State<SleepStoriesScreen> createState() => _SleepStoriesScreenState();
}

class _SleepStoriesScreenState extends State<SleepStoriesScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  String? _currentPlayingStory;
  Duration? _audioDuration;
  Duration? _audioPosition;
  bool _isPlaying = false;

  final List<Map<String, dynamic>> _sleepStories = [
    {
      'title': 'Moonlit Forest',
      'narrator': 'Sarah Mitchell',
      'duration': '25 min',
      'description':
          'Journey through a peaceful forest bathed in moonlight, where gentle sounds guide you to sleep.',
      'category': 'Nature',
      'gradient': purpleBlueGradient,
      'audioPath': 'assets/audio/sleep_meditation.mp3', // Placeholder
    },
    {
      'title': 'Ocean Dreams',
      'narrator': 'David Thompson',
      'duration': '30 min',
      'description':
          'Drift away on calm ocean waves as soothing narration carries you to restful sleep.',
      'category': 'Water',
      'gradient': primaryGradient,
      'audioPath': 'assets/audio/deep_meditation.mp3', // Placeholder
    },
    {
      'title': 'Mountain Sanctuary',
      'narrator': 'Emily Chen',
      'duration': '20 min',
      'description':
          'Find peace in a serene mountain retreat, surrounded by tranquil silence.',
      'category': 'Nature',
      'gradient': greenGradient,
      'audioPath': 'assets/audio/morning_meditation.mp3', // Placeholder
    },
    {
      'title': 'Starlit Journey',
      'narrator': 'Michael Roberts',
      'duration': '35 min',
      'description':
          'Embark on a cosmic adventure under the stars, drifting into deep relaxation.',
      'category': 'Fantasy',
      'gradient': pinkGradient,
      'audioPath': 'assets/audio/sleep_meditation.mp3', // Placeholder
    },
    {
      'title': 'Garden of Tranquility',
      'narrator': 'Sarah Mitchell',
      'duration': '22 min',
      'description':
          'Walk through a peaceful garden where every step brings deeper relaxation.',
      'category': 'Nature',
      'gradient': orangeGradient,
      'audioPath': 'assets/audio/stressRelief_meditation.mp3', // Placeholder
    },
  ];

  @override
  void initState() {
    super.initState();
    _audioPlayer.positionStream.listen((position) {
      if (mounted) {
        setState(() => _audioPosition = position);
      }
    });

    _audioPlayer.durationStream.listen((duration) {
      if (mounted) {
        setState(() => _audioDuration = duration);
      }
    });

    _audioPlayer.playerStateStream.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state.playing;
        });
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _playStory(String title, String audioPath) async {
    try {
      if (_currentPlayingStory == title && _isPlaying) {
        // Pause if already playing
        await _audioPlayer.pause();
        return;
      }

      await _audioPlayer.stop();
      await _audioPlayer.setAsset(audioPath);
      await _audioPlayer.play();

      setState(() {
        _currentPlayingStory = title;
      });
    } catch (e) {
      debugPrint('❌ Error playing sleep story: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content:
                  Text('Unable to play story. Audio file may be missing.')),
        );
      }
    }
  }

  Future<void> _stopStory() async {
    await _audioPlayer.stop();
    setState(() {
      _currentPlayingStory = null;
      _audioPosition = null;
      _audioDuration = null;
    });
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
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
        title: const Text('Sleep Stories'),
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
                    const Color(0xFF1A237E),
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
                          Icon(Icons.bedtime,
                              size: 64, color: Colors.white.withOpacity(0.9)),
                          const SizedBox(height: 12),
                          Text(
                            'Sleep Stories',
                            style: theme.textTheme.headlineMedium?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Drift off to peaceful narrations',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Current playing story (if any)
                    if (_currentPlayingStory != null) ...[
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.3),
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Icon(
                                  _isPlaying
                                      ? Icons.music_note
                                      : Icons.pause_circle,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _currentPlayingStory!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close,
                                      color: Colors.white),
                                  onPressed: _stopStory,
                                ),
                              ],
                            ),
                            if (_audioDuration != null) ...[
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Text(
                                    _formatDuration(
                                        _audioPosition ?? Duration.zero),
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12),
                                  ),
                                  Expanded(
                                    child: Slider(
                                      value: _audioPosition?.inSeconds
                                              .toDouble() ??
                                          0.0,
                                      max: _audioDuration?.inSeconds
                                              .toDouble() ??
                                          1.0,
                                      onChanged: (value) {
                                        _audioPlayer.seek(
                                            Duration(seconds: value.toInt()));
                                      },
                                      activeColor: Colors.white,
                                      inactiveColor:
                                          Colors.white.withOpacity(0.3),
                                    ),
                                  ),
                                  Text(
                                    _formatDuration(
                                        _audioDuration ?? Duration.zero),
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Stories list
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        itemCount: _sleepStories.length,
                        itemBuilder: (context, index) {
                          final story = _sleepStories[index];
                          final isPlaying =
                              _currentPlayingStory == story['title'];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: story['gradient'] as LinearGradient,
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
                                  onTap: () => _playStory(
                                    story['title'] as String,
                                    story['audioPath'] as String,
                                  ),
                                  borderRadius: BorderRadius.circular(16),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Row(
                                      children: [
                                        // Play button
                                        Container(
                                          width: 56,
                                          height: 56,
                                          decoration: BoxDecoration(
                                            color:
                                                Colors.white.withOpacity(0.2),
                                            shape: BoxShape.circle,
                                          ),
                                          child: Icon(
                                            isPlaying && _isPlaying
                                                ? Icons.pause
                                                : Icons.play_arrow,
                                            color: Colors.white,
                                            size: 32,
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        // Story details
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                story['title'] as String,
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 18,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                '${story['narrator']} • ${story['duration']}',
                                                style: TextStyle(
                                                  color: Colors.white
                                                      .withOpacity(0.9),
                                                  fontSize: 12,
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                story['description'] as String,
                                                style: TextStyle(
                                                  color: Colors.white
                                                      .withOpacity(0.8),
                                                  fontSize: 13,
                                                  height: 1.3,
                                                ),
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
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
