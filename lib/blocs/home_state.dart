import 'package:equatable/equatable.dart';
import '../models/game_item.dart';

enum HomeStatus { initial, loading, success, failure }

class HomeState extends Equatable {
  final HomeStatus status;
  final List<GameItem> games;
  final List<GameItem> searchResults;
  final String searchQuery;
  final bool isSearching;

  const HomeState({
    this.status = HomeStatus.initial,
    this.games = const [],
    this.searchResults = const [],
    this.searchQuery = '',
    this.isSearching = false,
  });

  HomeState copyWith({
    HomeStatus? status,
    List<GameItem>? games,
    List<GameItem>? searchResults,
    String? searchQuery,
    bool? isSearching,
  }) {
    return HomeState(
      status: status ?? this.status,
      games: games ?? this.games,
      searchResults: searchResults ?? this.searchResults,
      searchQuery: searchQuery ?? this.searchQuery,
      isSearching: isSearching ?? this.isSearching,
    );
  }

  @override
  List<Object?> get props =>
      [status, games, searchResults, searchQuery, isSearching];
}
