/// Yoga Video Asset Mappings
/// Maps yoga video titles to their YouTube video IDs
class YogaVideoAssets {
  // 7-Day Beginner Challenge Videos - YouTube IDs
  static const Map<String, String> beginnerChallengeVideos = {
    'Day 1: Gentle Start': 'v7AYKMP6rOE', // Yoga With Adriene - 20 Min Yoga For Complete Beginners
    'Day 2: Core Basics': 'tAzYHpMWDF4', // Yoga With Adriene - Core Practice
    'Day 3: Flow & Unwind': 'VaoV1PrYft4', // Yoga With Adriene - Morning Yoga
    'Day 4: Hip Openers': 'yHaaJqd63b0', // Yoga With Adriene - Hip Opening
    'Day 5: Shoulder Stretch': 'TfRrzLjWCo4', // Yoga With Adriene - Shoulders & Neck
    'Day 6: Balancing Poses': 'oBu-pQG6sTY', // Yoga With Adriene - Balance
    'Day 7: Full Body Flow': 'dEI5fLbXR-I', // Yoga With Adriene - Full Body Stretch
  };

  // 5-Day Flexibility Videos - YouTube IDs
  static const Map<String, String> flexibilityVideos = {
    'Day 1: Hamstrings': 'JJpGOhDQ6s0', // Yoga With Adriene - Hamstring Flexibility
    'Day 2: Hip Flexors': 'M_Ci90j8IHg', // Yoga With Adriene - Hip Flexibility
    'Day 3: Spine Mobility': '4pKly2JojMw', // Yoga With Adriene - Gentle Morning Yoga
    'Day 4: Shoulders & Neck': 'dEYgmuYxCLE', // Yoga With Adriene - Neck & Shoulder Relief
    'Day 5: Full Body Stretch': 'GLy2rYHwUqY', // Yoga With Adriene - Full Body Stretch
  };

  // 3-Day Core Strength Videos - YouTube IDs
  static const Map<String, String> coreStrengthVideos = {
    'Day 1: Core Foundation': 'tAzYHpMWDF4', // Yoga With Adriene - Core Practice
    'Day 2: Oblique Burner': 'RCPBfSWJqtI', // Yoga With Adriene - Core Strength
    'Day 3: Total Core': 'Jf5UjTNzHWY', // Yoga With Adriene - Total Body Workout
  };

  // Beginner Level Videos - YouTube IDs
  static const Map<String, String> beginnerVideos = {
    'Sun Salutation A': 'VT609I8OlCs', // Sun Salutation Tutorial
    'Basic Cat-Cow': 'vuyUwtHl694', // Cat Cow Pose Tutorial
    'Mountain Pose': '5NxDs-ovJU8', // Mountain Pose Tutorial
  };

  // Intermediate Level Videos - YouTube IDs
  static const Map<String, String> intermediateVideos = {
    'Warrior II Flow': 'oBu-pQG6sTY', // Yoga With Adriene - Warrior Flow
    'Crow Pose Tutorial': 'Rp9AUPIGvwg', // Yoga With Adriene - Crow Pose
    'Dolphin Pose': 'dEYgmuYxCLE', // Yoga With Adriene - Upper Body Yoga
  };

  // Advanced Level Videos - YouTube IDs
  static const Map<String, String> advancedVideos = {
    'Handstand Fundamentals': 'Jf5UjTNzHWY', // Yoga With Adriene - Strong Core
    'King Pigeon Pose': 'M_Ci90j8IHg', // Yoga With Adriene - Hip Opening
    'Firefly Pose': 'RCPBfSWJqtI', // Yoga With Adriene - Power Yoga
  };

  /// Get video asset path by title
  static String? getVideoAsset(String title) {
    // Search in all video maps
    final allVideos = <String, String>{
      ...beginnerChallengeVideos,
      ...flexibilityVideos,
      ...coreStrengthVideos,
      ...beginnerVideos,
      ...intermediateVideos,
      ...advancedVideos,
    };
    
    return allVideos[title];
  }

  /// Get all video assets grouped by category
  static Map<String, Map<String, String>> getAllVideosByCategory() {
    return {
      '7-Day Beginner Challenge': beginnerChallengeVideos,
      '5-Day Flexibility': flexibilityVideos,
      '3-Day Core Strength': coreStrengthVideos,
      'Beginner': beginnerVideos,
      'Intermediate': intermediateVideos,
      'Advanced': advancedVideos,
    };
  }
}
