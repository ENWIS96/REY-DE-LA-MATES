import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/player_stats.dart';

class StorageService {
  static const String _statsKey = 'player_stats';
  static const String _leaderboardKey = 'leaderboard';

  // Guardar estadísticas del jugador
  static Future<void> savePlayerStats(PlayerStats stats) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(stats.toJson());
    await prefs.setString(_statsKey, jsonString);
  }

  // Cargar estadísticas del jugador
  static Future<PlayerStats> loadPlayerStats() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_statsKey);
    
    if (jsonString == null) {
      return PlayerStats();
    }
    
    try {
      final json = jsonDecode(jsonString);
      return PlayerStats.fromJson(json);
    } catch (e) {
      return PlayerStats();
    }
  }

  // Actualizar puntuación del jugador
  static Future<void> updateScore(int points, bool correct) async {
    final stats = await loadPlayerStats();
    
    stats.totalScore += points;
    stats.totalQuestionsAnswered++;
    
    if (correct) {
      stats.totalCorrectAnswers++;
      stats.currentStreak++;
      if (stats.currentStreak > stats.bestStreak) {
        stats.bestStreak = stats.currentStreak;
      }
    } else {
      stats.totalWrongAnswers++;
      stats.currentStreak = 0;
    }
    
    await savePlayerStats(stats);
  }

  // Actualizar progreso de categoría
  static Future<void> updateCategoryProgress(String category, int level, int points) async {
    final stats = await loadPlayerStats();
    
    stats.categoryProgress[category] = level;
    stats.categoryScores[category] = (stats.categoryScores[category] ?? 0) + points;
    
    await savePlayerStats(stats);
  }

  // Guardar entrada en leaderboard
  static Future<void> saveToLeaderboard(String name, int score) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_leaderboardKey);
    
    List<Map<String, dynamic>> leaderboard = [];
    if (jsonString != null) {
      leaderboard = List<Map<String, dynamic>>.from(jsonDecode(jsonString));
    }
    
    leaderboard.add({
      'name': name,
      'score': score,
      'timestamp': DateTime.now().toIso8601String(),
    });
    
    // Ordenar por puntuación descendente y mantener top 10
    leaderboard.sort((a, b) => (b['score'] as int).compareTo(a['score'] as int));
    if (leaderboard.length > 10) {
      leaderboard = leaderboard.sublist(0, 10);
    }
    
    await prefs.setString(_leaderboardKey, jsonEncode(leaderboard));
  }

  // Obtener leaderboard
  static Future<List<Map<String, dynamic>>> getLeaderboard() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_leaderboardKey);
    
    if (jsonString == null) {
      return [];
    }
    
    try {
      return List<Map<String, dynamic>>.from(jsonDecode(jsonString));
    } catch (e) {
      return [];
    }
  }

  // Resetear todas las estadísticas
  static Future<void> resetAllStats() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_statsKey);
  }
}
