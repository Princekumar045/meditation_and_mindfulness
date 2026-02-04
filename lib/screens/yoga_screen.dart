<<<<<<< HEAD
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
          YogaVideo(title: 'Day 2: Core Basics', thumbnailUrl: 'https://img.youtube.com/vi/b_TTLmmQmXU/0.jpg', duration: Duration(minutes: 12), videoUrl: 'b_TTLmmQmXU'),
          YogaVideo(title: 'Day 3: Flow & Unwind', thumbnailUrl: 'https://img.youtube.com/vi/VaoV1PrYft4/0.jpg', duration: Duration(minutes: 15), videoUrl: 'VaoV1PrYft4'),
          YogaVideo(title: 'Day 4: Hip Openers', thumbnailUrl: 'https://img.youtube.com/vi/W9SaTiFOLEQ/0.jpg', duration: Duration(minutes: 10), videoUrl: 'W9SaTiFOLEQ'),
          YogaVideo(title: 'Day 5: Shoulder Stretch', thumbnailUrl: 'https://img.youtube.com/vi/3luPsAtMqfQ/0.jpg', duration: Duration(minutes: 12), videoUrl: '3luPsAtMqfQ'),
          YogaVideo(title: 'Day 6: Balancing Poses', thumbnailUrl: 'https://img.youtube.com/vi/oBu-pQG6sTY/0.jpg', duration: Duration(minutes: 15), videoUrl: 'oBu-pQG6sTY'),
          YogaVideo(title: 'Day 7: Full Body Flow', thumbnailUrl: 'https://img.youtube.com/vi/Eml2xnoLpYE/0.jpg', duration: Duration(minutes: 20), videoUrl: 'Eml2xnoLpYE'),
        ]),
    YogaProgram(
        title: '5-Day Flexibility',
        description: 'Improve your range of motion and reduce stiffness.',
        gradient: orangeGradient,
        imageUrl: 'https://picsum.photos/seed/p2/400/300',
        videos: [
          YogaVideo(title: 'Day 1: Hamstrings', thumbnailUrl: 'https://img.youtube.com/vi/xOfTY39I8rU/0.jpg', duration: Duration(minutes: 10), videoUrl: 'xOfTY39I8rU'),
          YogaVideo(title: 'Day 2: Hip Flexors', thumbnailUrl: 'https://img.youtube.com/vi/OcYulyMRdys/0.jpg', duration: Duration(minutes: 12), videoUrl: 'OcYulyMRdys'),
          YogaVideo(title: 'Day 3: Spine Mobility', thumbnailUrl: 'https://img.youtube.com/vi/4pKly2JojMw/0.jpg', duration: Duration(minutes: 15), videoUrl: '4pKly2JojMw'),
          YogaVideo(title: 'Day 4: Shoulders & Neck', thumbnailUrl: 'https://img.youtube.com/vi/X3-gKPNyrTA/0.jpg', duration: Duration(minutes: 10), videoUrl: 'X3-gKPNyrTA'),
          YogaVideo(title: 'Day 5: Full Body Stretch', thumbnailUrl: 'https://img.youtube.com/vi/GLy2rYHwUqY/0.jpg', duration: Duration(minutes: 20), videoUrl: 'GLy2rYHwUqY'),
        ]),
    YogaProgram(
        title: '3-Day Core Strength',
        description: 'Build a strong and stable core with these sessions.',
        gradient: greenGradient,
        imageUrl: 'https://picsum.photos/seed/p3/400/300',
        videos: [
          YogaVideo(title: 'Day 1: Core Foundation', thumbnailUrl: 'https://img.youtube.com/vi/_Mx24iENIEY/0.jpg', duration: Duration(minutes: 10), videoUrl: '_Mx24iENIEY'),
          YogaVideo(title: 'Day 2: Oblique Burner', thumbnailUrl: 'https://img.youtube.com/vi/jd349sJYkzs/0.jpg', duration: Duration(minutes: 12), videoUrl: 'jd349sJYkzs'),
          YogaVideo(title: 'Day 3: Total Core', thumbnailUrl: 'https://img.youtube.com/vi/BPobdbmzY9o/0.jpg', duration: Duration(minutes: 15), videoUrl: 'BPobdbmzY9o'),
        ]),
  ];

  final List<YogaVideo> _beginnerVideos = const [
    YogaVideo(title: 'Sun Salutation A', thumbnailUrl: 'https://img.youtube.com/vi/VT609I8OlCs/0.jpg', duration: Duration(minutes: 5), videoUrl: 'VT609I8OlCs'),
    YogaVideo(title: 'Basic Cat-Cow', thumbnailUrl: 'https://img.youtube.com/vi/vuyUwtHl694/0.jpg', duration: Duration(minutes: 3), videoUrl: 'vuyUwtHl694'),
    YogaVideo(title: 'Mountain Pose', thumbnailUrl: 'https://img.youtube.com/vi/5NxDs-ovJU8/0.jpg', duration: Duration(minutes: 2), videoUrl: '5NxDs-ovJU8'),
  ];
  final List<YogaVideo> _intermediateVideos = const [
    YogaVideo(title: 'Warrior II Flow', thumbnailUrl: 'https://img.youtube.com/vi/oBu-pQG6sTY/0.jpg', duration: Duration(minutes: 8), videoUrl: 'oBu-pQG6sTY'),
    YogaVideo(title: 'Crow Pose Tutorial', thumbnailUrl: 'https://img.youtube.com/vi/2uBjpDLf8bw/0.jpg', duration: Duration(minutes: 10), videoUrl: '2uBjpDLf8bw'),
    YogaVideo(title: 'Dolphin Pose', thumbnailUrl: 'https://img.youtube.com/vi/m-kFo6FdlBA/0.jpg', duration: Duration(minutes: 5), videoUrl: 'm-kFo6FdlBA'),
  ];
  final List<YogaVideo> _advancedVideos = const [
    YogaVideo(title: 'Handstand Fundamentals', thumbnailUrl: 'https://img.youtube.com/vi/aXDxa79u0xQ/0.jpg', duration: Duration(minutes: 15), videoUrl: 'aXDxa79u0xQ'),
    YogaVideo(title: 'King Pigeon Pose', thumbnailUrl: 'https://img.youtube.com/vi/M1gEGLtF1p0/0.jpg', duration: Duration(minutes: 12), videoUrl: 'M1gEGLtF1p0'),
    YogaVideo(title: 'Firefly Pose', thumbnailUrl: 'https://img.youtube.com/vi/xatM_sabgvI/0.jpg', duration: Duration(minutes: 7), videoUrl: 'xatM_sabgvI'),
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

=======
import 'package:flutter/material.dart';
import '../theme.dart';
import 'yoga_session_screen.dart';
import 'home_screen.dart';
import '../widgets/offline_banner.dart';

class YogaScreen extends StatelessWidget {
  const YogaScreen({super.key});

  static final _sessions = [
    {
      'title': 'Morning Flow',
      'minutes': 15,
      'subtitle': 'Wake up gently with gentle stretches and breathwork.',
      'postures': [
        {'name': 'Cat-Cow', 'desc': 'Warm the spine with slow flexion/extension.'},
        {'name': 'Downward Dog', 'desc': 'Stretch the hamstrings and shoulders.'},
        {'name': 'Low Lunge', 'desc': 'Open the hips and stretch the front leg.'},
      ],
      'gradient': purpleBlueGradient,
    },
    {
      'title': 'Flex & Release',
      'minutes': 30,
      'subtitle': 'Improve mobility with hip and spine opening sequences.',
      'postures': [
        {'name': 'Pigeon Pose', 'desc': 'Deep hip opener to release tension.'},
        {'name': 'Bridge', 'desc': 'Strengthen the back and open the chest.'},
        {'name': 'Seated Twist', 'desc': 'Mobilize the spine and massage organs.'},
      ],
      'gradient': greenGradient,
    },
    {
      'title': 'Power Vinyasa',
      'minutes': 45,
      'subtitle': 'Build strength and heat with a dynamic flow.',
      'postures': [
        {'name': 'Warrior II', 'desc': 'Build leg strength and stability.'},
        {'name': 'Chaturanga', 'desc': 'Strengthen the arms and core.'},
        {'name': 'Crow Pose', 'desc': 'Arm balance to test focus and strength.'},
      ],
      'gradient': orangeGradient,
    },
  ];

>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

<<<<<<< HEAD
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
          ])),

          const Icon(Icons.more_vert, color: Colors.white70)
        ]));
=======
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
                    theme.colorScheme.primary,
                    theme.colorScheme.secondary.withAlpha(15)
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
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
                              color: theme.colorScheme.onSurface)),
                      const SizedBox(height: 6),
                      Text('Short sequences to move, breathe and reset',
                          style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface.withAlpha(217))),
                      const SizedBox(height: 18),

                      // horizontal session cards
                      SizedBox(
                        height: 170,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _sessions.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (context, i) {
                            final s = _sessions[i];
                            final gradient = s['gradient'] as LinearGradient;
                            return _YogaCard(
                              title: s['title'] as String,
                              minutes: s['minutes'] as int,
                              subtitle: s['subtitle'] as String,
                              gradient: gradient,
                              onTap: () => _openSessionSheet(context, s),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      Text('More classes',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),

                      // list of longer classes
                      Expanded(
                        child: ListView(
                          children: [
                            const SizedBox(height: 6),
                            _ListClassTile(
                              icon: Icons.self_improvement,
                              iconColor: Colors.deepPurple,
                              title: 'Relax & Restore',
                              subtitle: 'Slow, supported sequences ideal before bed.',
                              minutes: 20,
                              gradient: pinkGradient,
                              onTap: () => _openSessionSheet(context, {
                                  'title': 'Relax & Restore',
                                  'minutes': 20,
                                  'subtitle':
                                      'Slow, supported sequences ideal before bed.',
                                  'gradient': pinkGradient,
                                  'postures': [
                                    {'name': 'Child Pose', 'desc': 'Rest and lengthen the back.'},
                                    {'name': 'Supported Bridge', 'desc': 'Gentle backbend with support.'},
                                  ],
                                }),
                            ),
                            const Divider(color: Colors.white12),
                            _ListClassTile(
                              icon: Icons.accessibility_new,
                              iconColor: Colors.teal,
                              title: 'Core Strength',
                              subtitle:
                                  'Focused core work to stabilize your practice.',
                              minutes: 25,
                              gradient: orangeGradient,
                              onTap: () => _openSessionSheet(context, {
                                'title': 'Core Strength',
                                'minutes': 25,
                                'subtitle':
                                    'Focused core work to stabilize your practice.',
                                'gradient': orangeGradient,
                                'postures': [
                                  {'name': 'Boat Pose', 'desc': 'Core strengthening balance.'},
                                  {'name': 'Plank', 'desc': 'Build core and shoulder stability.'},
                                ],
                              }),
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

  void _openSessionSheet(BuildContext context, Map<String, Object> s) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (c) {
        final title = s['title'] as String;
        final minutes = s['minutes'] as int;
        final subtitle = s['subtitle'] as String;
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(title,
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                  ),
                  Text('$minutes min',
                      style: Theme.of(context).textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: 8),
              Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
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
            final postures = s['postures'] as List? ?? const [];
            Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => YogaSessionScreen(
                title: title,
                minutes: minutes,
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
}

class _YogaCard extends StatelessWidget {
  final String title;
  final int minutes;
  final String subtitle;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _YogaCard(
      {required this.title,
      required this.minutes,
      required this.subtitle,
      required this.gradient,
      required this.onTap});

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
            Text(title,
                style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 18)),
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
                  decoration: BoxDecoration(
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
}

class _ListClassTile extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final int minutes;
  final LinearGradient gradient;
  final VoidCallback onTap;

  const _ListClassTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.minutes,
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
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
      trailing: Text('$minutes m',
          style: const TextStyle(fontWeight: FontWeight.w600)),
      onTap: onTap,
    );
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  }
}
