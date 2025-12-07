class AppConstants {
  // App Info
  static const String appName = 'Sales Bets';
  static const String appTagline = 'Win Big, Risk Nothing';
  
  // Credits
  static const int initialCredits = 1000;
  static const int minBetAmount = 10;
  static const int maxBetAmount = 500;
  
  // Colors - Vibrant and Modern
  static const int primaryColorValue = 0xFF6C5CE7; // Purple
  static const int accentColorValue = 0xFF00D9FF; // Cyan
  static const int successColorValue = 0xFF00E676; // Green
  static const int warningColorValue = 0xFFFFA726; // Orange
  static const int errorColorValue = 0xFFFF5252; // Red
  
  // Spacing
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;
  
  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
  
  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  
  // Firebase Collections
  static const String usersCollection = 'users';
  static const String teamsCollection = 'teams';
  static const String eventsCollection = 'events';
  static const String betsCollection = 'bets';
  static const String streamsCollection = 'streams';
  static const String chatCollection = 'chat';
  static const String achievementsCollection = 'achievements';
  static const String transactionsCollection = 'transactions';
  
  // Onboarding
  static const List<Map<String, String>> onboardingPages = [
    {
      'title': 'Welcome to Sales Bets',
      'description': 'The only platform where you can bet on business challenges and never lose your stake!',
      'icon': '🎯',
    },
    {
      'title': 'Win But Never Lose',
      'description': 'Place bets with confidence. Your credits stay safe - you only gain when teams succeed!',
      'icon': '💰',
    },
    {
      'title': 'Follow Your Favorites',
      'description': 'Track teams, watch live streams, and get notified about exciting challenges.',
      'icon': '⭐',
    },
    {
      'title': 'Earn Rewards',
      'description': 'Win credits, unlock achievements, and climb the leaderboard!',
      'icon': '🏆',
    },
  ];
  
  // Achievement Types
  static const String achievementFirstBet = 'first_bet';
  static const String achievementFirstWin = 'first_win';
  static const String achievement10Wins = '10_wins';
  static const String achievementFollower = 'first_follow';
  static const String achievementStreamer = 'watched_stream';
  static const String achievementBigWin = 'big_win';
}
