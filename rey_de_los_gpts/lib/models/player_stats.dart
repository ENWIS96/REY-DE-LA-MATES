class PlayerStats {
  int totalScore;
  int currentLevel;
  int totalCorrectAnswers;
  int totalWrongAnswers;
  int totalQuestionsAnswered;
  int currentStreak;
  int bestStreak;
  Map<String, int> categoryScores; // Score por categoría
  Map<String, int> categoryProgress; // Progreso por categoría (nivel)
  int stars;
  String playerName;

  PlayerStats({
    this.totalScore = 0,
    this.currentLevel = 1,
    this.totalCorrectAnswers = 0,
    this.totalWrongAnswers = 0,
    this.totalQuestionsAnswered = 0,
    this.currentStreak = 0,
    this.bestStreak = 0,
    Map<String, int>? categoryScores,
    Map<String, int>? categoryProgress,
    this.stars = 0,
    this.playerName = 'Jugador',
  })  : categoryScores = categoryScores ?? {},
        categoryProgress = categoryProgress ?? {};

  Map<String, dynamic> toJson() {
    return {
      'totalScore': totalScore,
      'currentLevel': currentLevel,
      'totalCorrectAnswers': totalCorrectAnswers,
      'totalWrongAnswers': totalWrongAnswers,
      'totalQuestionsAnswered': totalQuestionsAnswered,
      'currentStreak': currentStreak,
      'bestStreak': bestStreak,
      'categoryScores': categoryScores,
      'categoryProgress': categoryProgress,
      'stars': stars,
      'playerName': playerName,
    };
  }

  factory PlayerStats.fromJson(Map<String, dynamic> json) {
    return PlayerStats(
      totalScore: json['totalScore'] ?? 0,
      currentLevel: json['currentLevel'] ?? 1,
      totalCorrectAnswers: json['totalCorrectAnswers'] ?? 0,
      totalWrongAnswers: json['totalWrongAnswers'] ?? 0,
      totalQuestionsAnswered: json['totalQuestionsAnswered'] ?? 0,
      currentStreak: json['currentStreak'] ?? 0,
      bestStreak: json['bestStreak'] ?? 0,
      categoryScores: Map<String, int>.from(json['categoryScores'] ?? {}),
      categoryProgress: Map<String, int>.from(json['categoryProgress'] ?? {}),
      stars: json['stars'] ?? 0,
      playerName: json['playerName'] ?? 'Jugador',
    );
  }

  double get accuracy {
    if (totalQuestionsAnswered == 0) return 0.0;
    return (totalCorrectAnswers / totalQuestionsAnswered) * 100;
  }
}
