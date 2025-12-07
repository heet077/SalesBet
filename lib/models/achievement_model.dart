class AchievementModel {
  final String id;
  final String title;
  final String description;
  final String iconEmoji;
  final int creditsReward;
  final bool isUnlocked;
  final DateTime? unlockedAt;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.iconEmoji,
    this.creditsReward = 0,
    this.isUnlocked = false,
    this.unlockedAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'iconEmoji': iconEmoji,
      'creditsReward': creditsReward,
      'isUnlocked': isUnlocked,
      'unlockedAt': unlockedAt?.toIso8601String(),
    };
  }

  factory AchievementModel.fromMap(Map<String, dynamic> map) {
    return AchievementModel(
      id: map['id'] ?? '',
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      iconEmoji: map['iconEmoji'] ?? '🏆',
      creditsReward: map['creditsReward'] ?? 0,
      isUnlocked: map['isUnlocked'] ?? false,
      unlockedAt: map['unlockedAt'] != null 
          ? DateTime.parse(map['unlockedAt']) 
          : null,
    );
  }

  // Predefined achievements
  static List<AchievementModel> getDefaultAchievements() {
    return [
      AchievementModel(
        id: 'first_bet',
        title: 'First Bet',
        description: 'Place your first bet',
        iconEmoji: '🎯',
        creditsReward: 50,
      ),
      AchievementModel(
        id: 'first_win',
        title: 'First Victory',
        description: 'Win your first bet',
        iconEmoji: '🏆',
        creditsReward: 100,
      ),
      AchievementModel(
        id: '10_wins',
        title: 'Winning Streak',
        description: 'Win 10 bets',
        iconEmoji: '🔥',
        creditsReward: 500,
      ),
      AchievementModel(
        id: 'first_follow',
        title: 'Team Supporter',
        description: 'Follow your first team',
        iconEmoji: '⭐',
        creditsReward: 25,
      ),
      AchievementModel(
        id: 'watched_stream',
        title: 'Stream Viewer',
        description: 'Watch your first live stream',
        iconEmoji: '📺',
        creditsReward: 50,
      ),
      AchievementModel(
        id: 'big_win',
        title: 'Big Winner',
        description: 'Win 1000+ credits in a single bet',
        iconEmoji: '💎',
        creditsReward: 250,
      ),
    ];
  }
}
