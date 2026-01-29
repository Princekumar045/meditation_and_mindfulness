import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../models/yoga_models.dart';
import '../theme.dart';
import '../services/offline_storage_service.dart';

/// Full-screen yoga video playback screen with YouTube integration
class YogaVideoPlaybackScreen extends StatefulWidget {
  final YogaVideo video;

  const YogaVideoPlaybackScreen({
    super.key,
    required this.video,
  });

  @override
  State<YogaVideoPlaybackScreen> createState() => _YogaVideoPlaybackScreenState();
}

class _YogaVideoPlaybackScreenState extends State<YogaVideoPlaybackScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;
  Timer? _sessionTimer;
  int _sessionSeconds = 0;

  @override
  void initState() {
    super.initState();
    
    // Initialize YouTube player
    if (widget.video.videoUrl != null && widget.video.videoUrl!.isNotEmpty) {
      _controller = YoutubePlayerController(
        initialVideoId: widget.video.videoUrl!,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          controlsVisibleAtStart: true,
          hideControls: false,
          enableCaption: true,
        ),
      )..addListener(_listener);
    }
    
    // Start session timer
    _sessionTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_controller.value.isPlaying) {
        setState(() {
          _sessionSeconds++;
        });
      }
    });
  }

  void _listener() {
    if (_isPlayerReady && mounted && !_controller.value.isFullScreen) {
      setState(() {});
    }
    
    // Check if video ended
    if (_controller.value.playerState == PlayerState.ended) {
      _onVideoComplete();
    }
  }

  Future<void> _onVideoComplete() async {
    // Save yoga session
    try {
      await OfflineStorageService.saveYogaSession(
        poseName: widget.video.title,
        durationSeconds: _sessionSeconds,
        timestamp: DateTime.now(),
      );
      debugPrint('✅ Yoga session saved: ${widget.video.title}');
    } catch (e) {
      debugPrint('❌ Error saving yoga session: $e');
    }
    
    if (!mounted) return;
    
    _showCompletionDialog();
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('🎉 Session Complete!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Great job completing "${widget.video.title}"!'),
            const SizedBox(height: 8),
            Text(
              'Duration: ${(_sessionSeconds / 60).floor()} minutes ${_sessionSeconds % 60} seconds',
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Return to program screen
            },
            child: const Text('Done'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _controller.seekTo(Duration.zero);
                _sessionSeconds = 0;
              });
            },
            child: const Text('Replay'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _sessionTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      onExitFullScreen: () {
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
      },
      player: YoutubePlayer(
        controller: _controller,
        showVideoProgressIndicator: true,
        progressIndicatorColor: primaryColor,
        onReady: () {
          _isPlayerReady = true;
        },
        onEnded: (data) {
          _onVideoComplete();
        },
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                // Top bar with close button and title
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  color: Colors.black,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                      Expanded(
                        child: Text(
                          widget.video.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 48), // Balance the close button
                    ],
                  ),
                ),
                
                // YouTube Player
                player,
                
                // Video information
                Expanded(
                  child: Container(
                    color: Colors.black,
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.video.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Duration: ${widget.video.duration.inMinutes} minutes',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Session time: ${(_sessionSeconds / 60).floor()}m ${_sessionSeconds % 60}s',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.tips_and_updates,
                                color: Colors.white70,
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Follow along with the instructor. Take breaks if needed.',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
