import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/game_item.dart';

/// Mock API Service that simulates backend API calls
/// This loads data from database.json and provides methods
/// that mimic real API endpoints as defined in the report.md
class MockApiService {
  // Simulated database storage
  List<GameItem>? _cachedGames;

  /// Simulates: GET /games?keyword=''&page=1&limit=10&sort=asc
  /// Loads games from mock database and applies filters
  Future<List<GameItem>> getGames({
    String keyword = '',
    int page = 1,
    int limit = 10,
    String sort = 'asc',
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    // Load from cache or database
    if (_cachedGames == null) {
      final String jsonString =
          await rootBundle.loadString('lib/constants/database.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      _cachedGames = jsonList.map((json) => GameItem.fromJson(json)).toList();
    }

    // Apply keyword filter
    List<GameItem> filteredGames = _cachedGames!;
    if (keyword.isNotEmpty) {
      filteredGames = filteredGames
          .where((game) =>
              game.name.toLowerCase().contains(keyword.toLowerCase()) ||
              game.genre.toLowerCase().contains(keyword.toLowerCase()) ||
              game.developer.toLowerCase().contains(keyword.toLowerCase()))
          .toList();
    }

    // Apply sorting
    if (sort == 'asc') {
      filteredGames.sort((a, b) => a.name.compareTo(b.name));
    } else {
      filteredGames.sort((a, b) => b.name.compareTo(a.name));
    }

    // Apply pagination
    final startIndex = (page - 1) * limit;
    final endIndex = startIndex + limit;

    if (startIndex >= filteredGames.length) {
      return [];
    }

    return filteredGames.sublist(
      startIndex,
      endIndex > filteredGames.length ? filteredGames.length : endIndex,
    );
  }

  /// Simulates: GET /games/{id}
  /// Gets detailed information of a specific game
  Future<GameItem?> getGameById(String id) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    if (_cachedGames == null) {
      await getGames(); // Load cache
    }

    try {
      return _cachedGames!.firstWhere((game) => game.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Simulates: GET /games/{id}/reviews
  /// Gets all reviews for a specific game
  Future<List<Review>> getGameReviews(String gameId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 400));

    final game = await getGameById(gameId);
    return game?.reviews ?? [];
  }

  /// Simulates: POST /games/{id}/reviews
  /// Submits a new review for a game
  /// In mock mode, this doesn't persist but returns success
  Future<Map<String, dynamic>> postReview({
    required String gameId,
    required String reviewText,
    int rating = 5,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    // In a real implementation, this would:
    // 1. Send review to backend
    // 2. Backend would predict sentiment using ML model
    // 3. Return the review with predicted label

    // Mock response simulating successful review submission
    return {
      'success': true,
      'message': 'Review submitted successfully',
      'review': {
        '_id': 'mock_${DateTime.now().millisecondsSinceEpoch}',
        'user_id': 'current_user',
        'rating': rating,
        'comment': reviewText,
        'label': 'pending', // Would be predicted by ML model
        'created_at': DateTime.now().toIso8601String(),
      }
    };
  }

  /// Simulates: GET /games/{id}/stats
  /// Gets aggregated statistics for a game
  Future<Statistics> getGameStats(String gameId) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    final game = await getGameById(gameId);
    if (game == null) {
      throw Exception('Game not found');
    }

    return game.statistics;
  }

  /// Utility method to get all games without pagination
  /// Useful for search functionality
  Future<List<GameItem>> getAllGames() async {
    if (_cachedGames == null) {
      await getGames(limit: 1000); // Load all
    }
    return _cachedGames ?? [];
  }

  /// Clears the cache (useful for testing or refresh functionality)
  void clearCache() {
    _cachedGames = null;
  }
}
