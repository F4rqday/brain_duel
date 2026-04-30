class AppConstants {
  static const int questionTimeSeconds = 10;
  static const int totalQuestions = 10;
  static const int matchmakingTimeout = 30;

  static const int baseScore = 100;
  static const int fastBonus1 = 50; // 1–3 сек
  static const int fastBonus2 = 25; // 4–7 сек
  static const int wrongPenalty = -25;

  static const String usersCollection = 'users';
  static const String questionsCollection = 'questions';
  static const String lobbiesCollection = 'lobbies';

  static const List<Map<String, dynamic>> categories = [
    {'id': 'geography', 'name': 'География', 'emoji': '🌍'},
    {'id': 'movies', 'name': 'Кино', 'emoji': '🎬'},
    {'id': 'sports', 'name': 'Спорт', 'emoji': '⚽'},
    {'id': 'anime', 'name': 'Аниме', 'emoji': '🎌'},
    {'id': 'music', 'name': 'Музыка', 'emoji': '🎵'},
    {'id': 'games', 'name': 'Игры', 'emoji': '🎮'},
  ];
}
