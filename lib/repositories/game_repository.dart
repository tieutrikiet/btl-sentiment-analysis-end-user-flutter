import '../models/game_item.dart';
import '../services/mock_api_service.dart';

/// Repository pattern for game data access
/// This layer abstracts the data source (currently mock, can be real API later)
/// Following the repository pattern makes it easy to switch from mock to real backend
class GameRepository {
  final MockApiService _apiService;

  GameRepository(this._apiService);

  /// Fetches games with optional filters
  /// Maps to: GET /games?keyword=''&page=1&limit=10&sort=asc
  Future<List<GameItem>> fetchGames({
    String keyword = '',
    int page = 1,
    int limit = 10,
    String sort = 'asc',
  }) async {
    try {
      return await _apiService.getGames(
        keyword: keyword,
        page: page,
        limit: limit,
        sort: sort,
      );
    } catch (e) {
      throw Exception('Failed to fetch games: $e');
    }
  }

  /// Fetches a single game by ID
  /// Maps to: GET /games/{id}
  Future<GameItem?> fetchGameById(String id) async {
    try {
      return await _apiService.getGameById(id);
    } catch (e) {
      throw Exception('Failed to fetch game details: $e');
    }
  }

  /// Fetches reviews for a specific game
  /// Maps to: GET /games/{id}/reviews
  Future<List<Review>> fetchGameReviews(String gameId) async {
    try {
      return await _apiService.getGameReviews(gameId);
    } catch (e) {
      throw Exception('Failed to fetch reviews: $e');
    }
  }

  /// Submits a new review
  /// Maps to: POST /games/{id}/reviews
  Future<Map<String, dynamic>> submitReview({
    required String gameId,
    required String reviewText,
    int rating = 5,
  }) async {
    try {
      return await _apiService.postReview(
        gameId: gameId,
        reviewText: reviewText,
        rating: rating,
      );
    } catch (e) {
      throw Exception('Failed to submit review: $e');
    }
  }

  /// Fetches game statistics
  /// Maps to: GET /games/{id}/stats
  Future<Statistics> fetchGameStats(String gameId) async {
    try {
      return await _apiService.getGameStats(gameId);
    } catch (e) {
      throw Exception('Failed to fetch game stats: $e');
    }
  }

  /// Search games across all data
  Future<List<GameItem>> searchGames(String query) async {
    try {
      final allGames = await _apiService.getAllGames();
      if (query.isEmpty) return allGames;

      return allGames
          .where((game) =>
              game.name.toLowerCase().contains(query.toLowerCase()) ||
              game.genre.toLowerCase().contains(query.toLowerCase()) ||
              game.developer.toLowerCase().contains(query.toLowerCase()) ||
              game.description.toLowerCase().contains(query.toLowerCase()))
          .toList();
    } catch (e) {
      throw Exception('Failed to search games: $e');
    }
  }

  /// Refresh data (clears cache)
  void refresh() {
    _apiService.clearCache();
  }
}
