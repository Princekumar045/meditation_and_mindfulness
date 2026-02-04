import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
import '../services/offline_storage_service.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

<<<<<<< HEAD
class _StatsScreenState extends State<StatsScreen>
    with SingleTickerProviderStateMixin {
=======
class _StatsScreenState extends State<StatsScreen> {
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  bool _isLoading = true;
  int _totalMinutes = 0;
  int _currentStreak = 0;
  int _totalSessions = 0;
  int _yogaSessions = 0;
  int _journalEntries = 0;

<<<<<<< HEAD
  // For charts
  // List<Map<String, dynamic>> _recentSessions = [];
  Map<String, int> _weeklyMinutes = {};
  late TabController _tabController;
  // String _selectedPeriod = 'Week'; // Week or Month

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadStatistics();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

=======
  @override
  void initState() {
    super.initState();
    _loadStatistics();
  }

>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  Future<void> _loadStatistics() async {
    setState(() => _isLoading = true);
    try {
      final minutes = await OfflineStorageService.getTotalMeditationMinutes();
      final streak = await OfflineStorageService.getMeditationStreak();
<<<<<<< HEAD
      final meditationSessions =
          await OfflineStorageService.getMeditationSessions();
      final yogaSessions = await OfflineStorageService.getYogaSessions();
      final journalEntries = await OfflineStorageService.getJournalEntries();

      // Calculate weekly minutes for chart
      final weeklyData = _calculateWeeklyMinutes(meditationSessions);

=======
      final meditationSessions = await OfflineStorageService.getMeditationSessions();
      final yogaSessions = await OfflineStorageService.getYogaSessions();
      final journalEntries = await OfflineStorageService.getJournalEntries();

>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
      if (mounted) {
        setState(() {
          _totalMinutes = minutes;
          _currentStreak = streak;
          _totalSessions = meditationSessions.length;
          _yogaSessions = yogaSessions.length;
          _journalEntries = journalEntries.length;
<<<<<<< HEAD
          // _recentSessions = meditationSessions;
          _weeklyMinutes = weeklyData;
=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('❌ Error loading statistics: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

<<<<<<< HEAD
  Map<String, int> _calculateWeeklyMinutes(
      List<Map<String, dynamic>> sessions) {
    final Map<String, int> weeklyData = {};
    final now = DateTime.now();

    // Get last 7 days
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final key = DateFormat('EEE').format(date); // Mon, Tue, etc.
      weeklyData[key] = 0;
    }

    // Sum up minutes for each day
    for (final session in sessions) {
      try {
        final timestamp = session['timestamp'] as String;
        final sessionDate = DateTime.parse(timestamp);
        final dayKey = DateFormat('EEE').format(sessionDate);

        // Only count sessions from last 7 days
        if (now.difference(sessionDate).inDays < 7) {
          final duration = session['duration'] as int;
          weeklyData[dayKey] = (weeklyData[dayKey] ?? 0) + duration;
        }
      } catch (e) {
        debugPrint('Error parsing session: $e');
      }
    }

    return weeklyData;
  }

=======
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
<<<<<<< HEAD
      extendBodyBehindAppBar: false,
      appBar: AppBar(
        title: const Text('Progress Dashboard'),
        elevation: 0,
        centerTitle: true,
        backgroundColor: theme.colorScheme.primary,
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Overview'),
            Tab(text: 'Trends'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(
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
                child: const Center(child: CircularProgressIndicator()),
              ),
            )
          : Container(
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
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildOverviewTab(theme),
                  _buildTrendsTab(theme),
                ],
              ),
            ),
    );
  }

  Widget _buildOverviewTab(ThemeData theme) {
    return RefreshIndicator(
      onRefresh: _loadStatistics,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          16.0,
          16.0,
          16.0,
          16.0 + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Card
            Card(
              elevation: 4,
              margin: EdgeInsets.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      theme.colorScheme.primary,
                      theme.colorScheme.primary.withOpacity(0.8),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Column(
                  children: [
                    const Icon(
                      Icons.emoji_events,
                      size: 64,
                      color: Colors.white,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Keep Going!',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 28,
                        letterSpacing: -0.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'You\'re building great habits',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Statistics Grid
            Text(
              'Overview',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.0,
              children: [
                _StatCard(
                  icon: Icons.timer,
                  value: '$_totalMinutes',
                  label: 'Total Minutes',
                  color: Colors.blue,
                ),
                _StatCard(
                  icon: Icons.local_fire_department,
                  value: '$_currentStreak',
                  label: 'Day Streak',
                  color: Colors.orange,
                ),
                _StatCard(
                  icon: Icons.spa,
                  value: '$_totalSessions',
                  label: 'Meditations',
                  color: const Color(0xFF667EEA),
                ),
                _StatCard(
                  icon: Icons.sports_gymnastics,
                  value: '$_yogaSessions',
                  label: 'Yoga Sessions',
                  color: const Color(0xFFFF6B6B),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Activity Breakdown
            Text(
              'Activity Breakdown',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            _ActivityCard(
              icon: Icons.spa,
              title: 'Meditation',
              value: '$_totalSessions sessions',
              subtitle: '$_totalMinutes minutes',
              color: const Color(0xFF667EEA),
            ),
            const SizedBox(height: 12),
            _ActivityCard(
              icon: Icons.sports_gymnastics,
              title: 'Yoga',
              value: '$_yogaSessions sessions',
              subtitle: 'Build strength & flexibility',
              color: const Color(0xFFFF6B6B),
            ),
            const SizedBox(height: 12),
            _ActivityCard(
              icon: Icons.book,
              title: 'Journal',
              value: '$_journalEntries entries',
              subtitle: 'Track your thoughts',
              color: const Color(0xFFF093FB),
            ),
            const SizedBox(height: 24),

            // Achievements Section
            Text(
              'Achievements',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _AchievementBadge(
                      icon: Icons.star,
                      title: 'First Step',
                      description: 'Completed your first session',
                      achieved: _totalSessions > 0,
                    ),
                    const Divider(height: 24),
                    _AchievementBadge(
                      icon: Icons.local_fire_department,
                      title: 'Week Warrior',
                      description: 'Maintained a 7-day streak',
                      achieved: _currentStreak >= 7,
                    ),
                    const Divider(height: 24),
                    _AchievementBadge(
                      icon: Icons.emoji_events,
                      title: 'Mindful Master',
                      description: 'Completed 50+ sessions',
                      achieved: _totalSessions >= 50,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendsTab(ThemeData theme) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        16.0,
        16.0,
        16.0,
        16.0 + MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Weekly Progress Chart
          Text(
            'Weekly Progress',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Last 7 Days',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Minutes',
                          style: TextStyle(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 200,
                    child: _weeklyMinutes.isEmpty
                        ? const Center(
                            child: Text('No data available'),
                          )
                        : BarChart(
                            BarChartData(
                              alignment: BarChartAlignment.spaceAround,
                              maxY: (_weeklyMinutes.values
                                          .reduce((a, b) => a > b ? a : b) +
                                      10)
                                  .toDouble(),
                              barTouchData: BarTouchData(
                                enabled: true,
                                touchTooltipData: BarTouchTooltipData(
                                  getTooltipItem:
                                      (group, groupIndex, rod, rodIndex) {
                                    return BarTooltipItem(
                                      '${rod.toY.round()} min',
                                      const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    );
                                  },
                                ),
                              ),
                              titlesData: FlTitlesData(
                                show: true,
                                bottomTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    getTitlesWidget: (value, meta) {
                                      final keys = _weeklyMinutes.keys.toList();
                                      if (value.toInt() < keys.length) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(top: 8.0),
                                          child: Text(
                                            keys[value.toInt()],
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        );
                                      }
                                      return const Text('');
                                    },
                                  ),
                                ),
                                leftTitles: AxisTitles(
                                  sideTitles: SideTitles(
                                    showTitles: true,
                                    reservedSize: 40,
                                    getTitlesWidget: (value, meta) {
                                      return Text(
                                        value.toInt().toString(),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                                topTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                                rightTitles: const AxisTitles(
                                  sideTitles: SideTitles(showTitles: false),
                                ),
                              ),
                              borderData: FlBorderData(show: false),
                              gridData: FlGridData(
                                show: true,
                                drawVerticalLine: false,
                                getDrawingHorizontalLine: (value) {
                                  return FlLine(
                                    color: Colors.grey[300],
                                    strokeWidth: 1,
                                  );
                                },
                              ),
                              barGroups: _weeklyMinutes.entries
                                  .toList()
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                return BarChartGroupData(
                                  x: entry.key,
                                  barRods: [
                                    BarChartRodData(
                                      toY: entry.value.value.toDouble(),
                                      color: theme.colorScheme.primary,
                                      width: 20,
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(6),
                                        topRight: Radius.circular(6),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Insights Section
          Text(
            'Insights & Trends',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 16),
          Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _InsightRow(
                    icon: Icons.trending_up,
                    title: 'Best Day',
                    value: _getBestDay(),
                    color: Colors.green,
                  ),
                  const Divider(height: 24),
                  _InsightRow(
                    icon: Icons.schedule,
                    title: 'Average Session',
                    value: _totalSessions > 0
                        ? '${(_totalMinutes / _totalSessions).toStringAsFixed(1)} min'
                        : '0 min',
                    color: Colors.blue,
                  ),
                  const Divider(height: 24),
                  _InsightRow(
                    icon: Icons.calendar_today,
                    title: 'This Week',
                    value:
                        '${_weeklyMinutes.values.reduce((a, b) => a + b)} min',
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Progress Summary
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.lightbulb_outline,
                        color: theme.colorScheme.primary,
                        size: 26,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        'Your Progress',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _getProgressMessage(),
                    style: TextStyle(
                      color: Colors.grey[800],
                      height: 1.5,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  String _getBestDay() {
    if (_weeklyMinutes.isEmpty) return 'N/A';
    final bestEntry = _weeklyMinutes.entries.reduce(
      (a, b) => a.value > b.value ? a : b,
    );
    return '${bestEntry.key} (${bestEntry.value} min)';
  }

  String _getProgressMessage() {
    if (_totalSessions == 0) {
      return 'Start your mindfulness journey today! Complete your first meditation session to begin tracking your progress.';
    } else if (_currentStreak >= 7) {
      return 'Outstanding! You\'ve maintained a ${_currentStreak}-day streak. Keep up the excellent work on your mindfulness journey.';
    } else if (_totalSessions >= 10) {
      return 'Great progress! You\'ve completed $_totalSessions sessions. Try to meditate daily to build a stronger habit.';
    } else {
      return 'You\'re off to a good start with $_totalSessions sessions! Consistency is key - aim for daily practice to see the best results.';
    }
  }
}

class _InsightRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _InsightRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
=======
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Your Statistics'),
        elevation: 0,
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadStatistics,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.fromLTRB(
                  16.0,
                  16.0,
                  16.0,
                  16.0 + MediaQuery.of(context).padding.bottom,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Summary Card
                    Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              theme.colorScheme.primary,
                              theme.colorScheme.primary.withOpacity(0.7),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.emoji_events,
                              size: 48,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Keep Going!',
                              style: theme.textTheme.headlineSmall?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'You\'re building great habits',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Statistics Grid
                    Text(
                      'Overview',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1.2,
                      children: [
                        _StatCard(
                          icon: Icons.timer,
                          value: '$_totalMinutes',
                          label: 'Total Minutes',
                          color: Colors.blue,
                        ),
                        _StatCard(
                          icon: Icons.local_fire_department,
                          value: '$_currentStreak',
                          label: 'Day Streak',
                          color: Colors.orange,
                        ),
                        _StatCard(
                          icon: Icons.self_improvement,
                          value: '$_totalSessions',
                          label: 'Meditations',
                          color: Colors.purple,
                        ),
                        _StatCard(
                          icon: Icons.fitness_center,
                          value: '$_yogaSessions',
                          label: 'Yoga Sessions',
                          color: Colors.green,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Activity Breakdown
                    Text(
                      'Activity Breakdown',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _ActivityCard(
                      icon: Icons.self_improvement,
                      title: 'Meditation',
                      value: '$_totalSessions sessions',
                      subtitle: '$_totalMinutes minutes',
                      color: Colors.purple,
                    ),
                    const SizedBox(height: 12),
                    _ActivityCard(
                      icon: Icons.fitness_center,
                      title: 'Yoga',
                      value: '$_yogaSessions sessions',
                      subtitle: 'Build strength & flexibility',
                      color: Colors.green,
                    ),
                    const SizedBox(height: 12),
                    _ActivityCard(
                      icon: Icons.book,
                      title: 'Journal',
                      value: '$_journalEntries entries',
                      subtitle: 'Track your thoughts',
                      color: Colors.deepPurple,
                    ),
                    const SizedBox(height: 24),

                    // Achievements Section
                    Text(
                      'Achievements',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _AchievementBadge(
                              icon: Icons.star,
                              title: 'First Step',
                              description: 'Completed your first session',
                              achieved: _totalSessions > 0,
                            ),
                            const Divider(height: 24),
                            _AchievementBadge(
                              icon: Icons.local_fire_department,
                              title: 'Week Warrior',
                              description: 'Maintained a 7-day streak',
                              achieved: _currentStreak >= 7,
                            ),
                            const Divider(height: 24),
                            _AchievementBadge(
                              icon: Icons.emoji_events,
                              title: 'Mindful Master',
                              description: 'Completed 50+ sessions',
                              achieved: _totalSessions >= 50,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
<<<<<<< HEAD
        padding: const EdgeInsets.all(16),
=======
        padding: const EdgeInsets.all(12),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
<<<<<<< HEAD
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(height: 12),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
=======
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _ActivityCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
<<<<<<< HEAD
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
=======
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool achieved;

  const _AchievementBadge({
    required this.icon,
    required this.title,
    required this.description,
    required this.achieved,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: achieved
                ? Colors.amber.withOpacity(0.2)
                : Colors.grey.withOpacity(0.15),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: achieved ? Colors.amber : Colors.grey.shade500,
            size: 32,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: achieved ? Colors.black87 : Colors.grey.shade700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (achieved) ...[
                    const SizedBox(width: 8),
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 20),
                  ],
                ],
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  fontSize: 13,
                  color: achieved ? Colors.grey.shade700 : Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
=======
    return Opacity(
      opacity: achieved ? 1.0 : 0.4,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: achieved ? Colors.amber.withOpacity(0.2) : Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: achieved ? Colors.amber : Colors.grey,
              size: 32,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (achieved) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.check_circle, color: Colors.green, size: 20),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
>>>>>>> bef4811d57711db731ee1d3273dab62ee3f2d7e9
    );
  }
}
