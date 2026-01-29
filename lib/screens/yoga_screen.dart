import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:meditation_and_mindfulness/screens/yoga_program_screen.dart';
import '../theme.dart';
import '../models/yoga_models.dart';
import '../services/yoga_service.dart';
import '../data/yoga_videos.dart';
import 'home_screen.dart';
import 'yoga_video_playback_screen.dart';
import '../widgets/offline_banner.dart';

class YogaScreen extends StatefulWidget {
  const YogaScreen({super.key});

  @override
  State<YogaScreen> createState() => _YogaScreenState();
}

class _YogaScreenState extends State<YogaScreen> {
  final YogaService _yogaService = YogaService();
  bool _isLoading = true;

  final List<YogaProgram> _programs = const [
    YogaProgram(
        title: '7-Day Beginner Challenge',
        description: 'A week of foundational yoga to get you started.',
        gradient: pinkGradient,
        imageUrl: 'https://picsum.photos/seed/p1/400/300',
        videos: [
          YogaVideo(title: 'Day 1: Gentle Start', thumbnailUrl: 'https://img.youtube.com/vi/v7AYKMP6rOE/0.jpg', duration: Duration(minutes: 10), videoUrl: 'v7AYKMP6rOE'),
          YogaVideo(title: 'Day 2: Core Basics', thumbnailUrl: 'https://img.youtube.com/vi/tAzYHpMWDF4/0.jpg', duration: Duration(minutes: 12), videoUrl: 'tAzYHpMWDF4'),
          YogaVideo(title: 'Day 3: Flow & Unwind', thumbnailUrl: 'https://img.youtube.com/vi/VaoV1PrYft4/0.jpg', duration: Duration(minutes: 15), videoUrl: 'VaoV1PrYft4'),
          YogaVideo(title: 'Day 4: Hip Openers', thumbnailUrl: 'https://img.youtube.com/vi/yHaaJqd63b0/0.jpg', duration: Duration(minutes: 10), videoUrl: 'yHaaJqd63b0'),
          YogaVideo(title: 'Day 5: Shoulder Stretch', thumbnailUrl: 'https://img.youtube.com/vi/TfRrzLjWCo4/0.jpg', duration: Duration(minutes: 12), videoUrl: 'TfRrzLjWCo4'),
          YogaVideo(title: 'Day 6: Balancing Poses', thumbnailUrl: 'https://img.youtube.com/vi/oBu-pQG6sTY/0.jpg', duration: Duration(minutes: 15), videoUrl: 'oBu-pQG6sTY'),
          YogaVideo(title: 'Day 7: Full Body Flow', thumbnailUrl: 'https://img.youtube.com/vi/dEI5fLbXR-I/0.jpg', duration: Duration(minutes: 20), videoUrl: 'dEI5fLbXR-I'),
        ]),
    YogaProgram(
        title: '5-Day Flexibility',
        description: 'Improve your range of motion and reduce stiffness.',
        gradient: orangeGradient,
        imageUrl: 'https://picsum.photos/seed/p2/400/300',
        videos: [
          YogaVideo(title: 'Day 1: Hamstrings', thumbnailUrl: 'https://img.youtube.com/vi/JJpGOhDQ6s0/0.jpg', duration: Duration(minutes: 10), videoUrl: 'JJpGOhDQ6s0'),
          YogaVideo(title: 'Day 2: Hip Flexors', thumbnailUrl: 'https://img.youtube.com/vi/M_Ci90j8IHg/0.jpg', duration: Duration(minutes: 12), videoUrl: 'M_Ci90j8IHg'),
          YogaVideo(title: 'Day 3: Spine Mobility', thumbnailUrl: 'https://img.youtube.com/vi/4pKly2JojMw/0.jpg', duration: Duration(minutes: 15), videoUrl: '4pKly2JojMw'),
          YogaVideo(title: 'Day 4: Shoulders & Neck', thumbnailUrl: 'https://img.youtube.com/vi/dEYgmuYxCLE/0.jpg', duration: Duration(minutes: 10), videoUrl: 'dEYgmuYxCLE'),
          YogaVideo(title: 'Day 5: Full Body Stretch', thumbnailUrl: 'https://img.youtube.com/vi/GLy2rYHwUqY/0.jpg', duration: Duration(minutes: 20), videoUrl: 'GLy2rYHwUqY'),
        ]),
    YogaProgram(
        title: '3-Day Core Strength',
        description: 'Build a strong and stable core with these sessions.',
        gradient: greenGradient,
        imageUrl: 'https://picsum.photos/seed/p3/400/300',
        videos: [
          YogaVideo(title: 'Day 1: Core Foundation', thumbnailUrl: 'https://img.youtube.com/vi/tAzYHpMWDF4/0.jpg', duration: Duration(minutes: 10), videoUrl: 'tAzYHpMWDF4'),
          YogaVideo(title: 'Day 2: Oblique Burner', thumbnailUrl: 'https://img.youtube.com/vi/RCPBfSWJqtI/0.jpg', duration: Duration(minutes: 12), videoUrl: 'RCPBfSWJqtI'),
          YogaVideo(title: 'Day 3: Total Core', thumbnailUrl: 'https://img.youtube.com/vi/Jf5UjTNzHWY/0.jpg', duration: Duration(minutes: 15), videoUrl: 'Jf5UjTNzHWY'),
        ]),
  ];

  final List<YogaVideo> _beginnerVideos = const [
    YogaVideo(title: 'Sun Salutation A', thumbnailUrl: 'https://img.youtube.com/vi/VT609I8OlCs/0.jpg', duration: Duration(minutes: 5), videoUrl: 'VT609I8OlCs'),
    YogaVideo(title: 'Basic Cat-Cow', thumbnailUrl: 'https://img.youtube.com/vi/vuyUwtHl694/0.jpg', duration: Duration(minutes: 3), videoUrl: 'vuyUwtHl694'),
    YogaVideo(title: 'Mountain Pose', thumbnailUrl: 'https://img.youtube.com/vi/5NxDs-ovJU8/0.jpg', duration: Duration(minutes: 2), videoUrl: '5NxDs-ovJU8'),
  ];
  final List<YogaVideo> _intermediateVideos = const [
    YogaVideo(title: 'Warrior II Flow', thumbnailUrl: 'https://img.youtube.com/vi/oBu-pQG6sTY/0.jpg', duration: Duration(minutes: 8), videoUrl: 'oBu-pQG6sTY'),
    YogaVideo(title: 'Crow Pose Tutorial', thumbnailUrl: 'https://img.youtube.com/vi/Rp9AUPIGvwg/0.jpg', duration: Duration(minutes: 10), videoUrl: 'Rp9AUPIGvwg'),
    YogaVideo(title: 'Dolphin Pose', thumbnailUrl: 'https://img.youtube.com/vi/dEYgmuYxCLE/0.jpg', duration: Duration(minutes: 5), videoUrl: 'dEYgmuYxCLE'),
  ];
  final List<YogaVideo> _advancedVideos = const [
    YogaVideo(title: 'Handstand Fundamentals', thumbnailUrl: 'https://img.youtube.com/vi/Jf5UjTNzHWY/0.jpg', duration: Duration(minutes: 15), videoUrl: 'Jf5UjTNzHWY'),
    YogaVideo(title: 'King Pigeon Pose', thumbnailUrl: 'https://img.youtube.com/vi/M_Ci90j8IHg/0.jpg', duration: Duration(minutes: 12), videoUrl: 'M_Ci90j8IHg'),
    YogaVideo(title: 'Firefly Pose', thumbnailUrl: 'https://img.youtube.com/vi/RCPBfSWJqtI/0.jpg', duration: Duration(minutes: 7), videoUrl: 'RCPBfSWJqtI'),
  ];

  @override
  void initState() {
    super.initState();
    _loadYogaSessions();
  }

  Future<void> _loadYogaSessions() async {
    await _yogaService.getAllSessions();
    setState(() {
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
            gradient: LinearGradient(colors: [theme.colorScheme.primary.withAlpha(235), theme.colorScheme.secondary.withAlpha(15)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
          ),
          child: const Center(child: CircularProgressIndicator(color: Colors.white)),
        ),
      );
    }

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () async {
            final navigator = Navigator.of(context);
            final didPop = await navigator.maybePop();
            if (!didPop) {
              navigator.pushReplacement(MaterialPageRoute(builder: (_) => HomeScreen()));
            }
          }),
          title: const Text('Yoga'),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
          actions: const [Padding(padding: EdgeInsets.only(right: 8.0), child: OfflineIndicator())],
        ),
        extendBodyBehindAppBar: true,
        body: Stack(children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [theme.colorScheme.primary.withAlpha(235), theme.colorScheme.secondary.withAlpha(15)], begin: Alignment.topCenter, end: Alignment.bottomCenter),
              ),
            ),
          ),
          Positioned(top: 120, right: -80, child: Icon(Icons.spa, size: 300, color: Colors.white.withOpacity(0.05))),
          Column(children: [
            const OfflineBanner(),
            const SizedBox(height: kToolbarHeight + 20),
            _buildProgramsSection(),
            const TabBar(tabs: [Tab(text: 'Beginner'), Tab(text: 'Intermediate'), Tab(text: 'Advanced')], labelColor: Colors.white, unselectedLabelColor: Colors.white70, indicatorColor: Colors.white, indicatorSize: TabBarIndicatorSize.label),
            Expanded(child: TabBarView(children: [_buildVideosList(_beginnerVideos), _buildVideosList(_intermediateVideos), _buildVideosList(_advancedVideos)]))])])
      )
    );
  }

  Widget _buildProgramsSection() {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Padding(padding: EdgeInsets.fromLTRB(16, 16, 16, 8), child: Text('Yoga Programs', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))),
      SizedBox(height: 160, child: ListView.builder(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), itemCount: _programs.length, itemBuilder: (context, index) => _ProgramCard(program: _programs[index]))),
      const SizedBox(height: 16)
    ]);
  }

  Widget _buildVideosList(List<YogaVideo> videos) {
    return ListView.builder(padding: const EdgeInsets.fromLTRB(16, 16, 16, 16), itemCount: videos.length, itemBuilder: (context, index) => _VideoCard(video: videos[index], index: index));
  }
}

class _ProgramCard extends StatelessWidget {
  final YogaProgram program;

  const _ProgramCard({Key? key, required this.program}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color shadowColor = Colors.black.withOpacity(0.4);
    if (program.gradient is LinearGradient) {
      shadowColor = (program.gradient as LinearGradient).colors.last.withOpacity(0.4);
    }

    return InkWell(
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => YogaProgramScreen(program: program))),
        borderRadius: BorderRadius.circular(16),
        child: Container(
            width: 280,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(gradient: program.gradient, borderRadius: BorderRadius.circular(16), boxShadow: [BoxShadow(color: shadowColor, blurRadius: 10, offset: const Offset(0, 5))]),
            child: Padding(padding: const EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(program.title, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Expanded(child: Text(program.description, style: const TextStyle(color: Colors.white70, fontSize: 14))),
              const Row(mainAxisAlignment: MainAxisAlignment.end, children: [Text('Start Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), SizedBox(width: 4), Icon(Icons.arrow_forward_ios, color: Colors.white, size: 14)])
            ]))));
  }
}

class _VideoCard extends StatefulWidget {
  final YogaVideo video;
  final int index;

  const _VideoCard({Key? key, required this.video, required this.index}) : super(key: key);

  @override
  State<_VideoCard> createState() => _VideoCardState();
}

class _VideoCardState extends State<_VideoCard> {
  bool _isAnimated = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(milliseconds: 100 * widget.index), () {
      if (mounted) {
        setState(() => _isAnimated = true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
        duration: const Duration(milliseconds: 400),
        opacity: _isAnimated ? 1.0 : 0.0,
        curve: Curves.easeOut,
        child: AnimatedContainer(
            duration: const Duration(milliseconds: 400),
            transform: Matrix4.translationValues(0, _isAnimated ? 0 : 50, 0),
            curve: Curves.easeOut,
            child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => YogaVideoPlaybackScreen(video: widget.video),
                  ),
                ),
                child: Card(
                    color: Colors.white.withOpacity(0.15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.white.withOpacity(0.2))),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    clipBehavior: Clip.antiAlias,
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildThumbnail(), _buildVideoInfo(context)])))))));
  }

  Widget _buildThumbnail() {
    return Stack(alignment: Alignment.center, children: [
      Image.network(widget.video.thumbnailUrl, height: 180, width: double.infinity, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Container(height: 180, color: Colors.grey[300]?.withOpacity(0.5), child: Icon(Icons.video_camera_back_outlined, color: Colors.grey[600], size: 50))),
      Container(height: 180, decoration: BoxDecoration(color: Colors.black.withOpacity(0.2))),
      const Icon(Icons.play_circle_outline, color: Colors.white, size: 60)
    ]);
  }

  Widget _buildVideoInfo(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(widget.video.title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16), maxLines: 2, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Text('${widget.video.duration.inMinutes} min', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.white.withOpacity(0.8)))
          ])),
          const Icon(Icons.more_vert, color: Colors.white70)
        ]));
  }
}
