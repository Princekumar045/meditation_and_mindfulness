import '../models/yoga_models.dart';

/// Service to integrate with yoga_engine package
/// You can extend this to use yoga_engine package features
class YogaService {
  // You can use yoga_engine package features here
  // For example, to get yoga pose sequences, timers, etc.

  /// Get recommended yoga sessions based on user level
  Future<List<YogaSession>> getRecommendedSessions(
      YogaDifficulty difficulty) async {
    // This is where you can integrate yoga_engine package features
    // For now, returning predefined sessions

    final allSessions = _getAllSessions();
    return allSessions.where((s) => s.difficulty == difficulty).toList();
  }

  /// Get all available yoga sessions
  Future<List<YogaSession>> getAllSessions() async {
    return _getAllSessions();
  }

  /// Get a specific yoga session by title
  Future<YogaSession?> getSessionByTitle(String title) async {
    final sessions = _getAllSessions();
    try {
      return sessions.firstWhere((s) => s.title == title);
    } catch (e) {
      return null;
    }
  }

  List<YogaSession> _getAllSessions() {
    return [
      YogaSession(
        title: 'Morning Flow',
        duration: const Duration(minutes: 15),
        description: 'Wake up gently with gentle stretches and breathwork.',
        difficulty: YogaDifficulty.beginner,
        poses: [
          YogaPose(
            name: 'Cat-Cow',
            duration: const Duration(seconds: 60),
            description: 'Warm the spine with slow flexion/extension.',
          ),
          YogaPose(
            name: 'Downward Dog',
            duration: const Duration(seconds: 60),
            description: 'Stretch the hamstrings and shoulders.',
          ),
          YogaPose(
            name: 'Low Lunge',
            duration: const Duration(seconds: 60),
            description: 'Open the hips and stretch the front leg.',
          ),
        ],
      ),
      YogaSession(
        title: 'Flex & Release',
        duration: const Duration(minutes: 30),
        description: 'Improve mobility with hip and spine opening sequences.',
        difficulty: YogaDifficulty.intermediate,
        poses: [
          YogaPose(
            name: 'Pigeon Pose',
            duration: const Duration(seconds: 90),
            description: 'Deep hip opener to release tension.',
          ),
          YogaPose(
            name: 'Bridge',
            duration: const Duration(seconds: 60),
            description: 'Strengthen the back and open the chest.',
          ),
          YogaPose(
            name: 'Seated Twist',
            duration: const Duration(seconds: 60),
            description: 'Mobilize the spine and massage organs.',
          ),
        ],
      ),
      YogaSession(
        title: 'Power Vinyasa',
        duration: const Duration(minutes: 45),
        description: 'Build strength and heat with a dynamic flow.',
        difficulty: YogaDifficulty.advanced,
        poses: [
          YogaPose(
            name: 'Warrior II',
            duration: const Duration(seconds: 90),
            description: 'Build leg strength and stability.',
          ),
          YogaPose(
            name: 'Chaturanga',
            duration: const Duration(seconds: 60),
            description: 'Strengthen the arms and core.',
          ),
          YogaPose(
            name: 'Crow Pose',
            duration: const Duration(seconds: 60),
            description: 'Arm balance to test focus and strength.',
          ),
        ],
      ),
      YogaSession(
        title: 'Relax & Restore',
        duration: const Duration(minutes: 20),
        description: 'Slow, supported sequences ideal before bed.',
        difficulty: YogaDifficulty.beginner,
        poses: [
          YogaPose(
            name: 'Child Pose',
            duration: const Duration(seconds: 90),
            description: 'Rest and lengthen the back.',
          ),
          YogaPose(
            name: 'Supported Bridge',
            duration: const Duration(seconds: 90),
            description: 'Gentle backbend with support.',
          ),
        ],
      ),
      YogaSession(
        title: 'Core Strength',
        duration: const Duration(minutes: 25),
        description: 'Focused core work to stabilize your practice.',
        difficulty: YogaDifficulty.intermediate,
        poses: [
          YogaPose(
            name: 'Boat Pose',
            duration: const Duration(seconds: 60),
            description: 'Core strengthening balance.',
          ),
          YogaPose(
            name: 'Plank',
            duration: const Duration(seconds: 90),
            description: 'Build core and shoulder stability.',
          ),
        ],
      ),
    ];
  }
}
