import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/game_item.dart';
import '../repositories/game_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GameRepository _gameRepository;

  HomeBloc(this._gameRepository) : super(const HomeState()) {
    on<LoadGames>(_onLoadGames);
    on<SearchGames>(_onSearchGames);
    on<ClearSearch>(_onClearSearch);
  }

  Future<void> _onLoadGames(LoadGames event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading));

    try {
      // Fetch games from repository (which uses mock API service)
      // This simulates: GET /games?keyword=''&page=1&limit=100&sort=asc
      final List<GameItem> games = await _gameRepository.fetchGames(
        limit: 100, // Load more games for better UX
      );

      emit(state.copyWith(
        status: HomeStatus.success,
        games: games,
      ));
    } catch (e) {
      emit(state.copyWith(status: HomeStatus.failure));
    }
  }

  Future<void> _onSearchGames(
      SearchGames event, Emitter<HomeState> emit) async {
    if (event.query.isEmpty) {
      emit(state.copyWith(
        isSearching: false,
        searchQuery: '',
        searchResults: [],
      ));
      return;
    }

    emit(state.copyWith(status: HomeStatus.loading));

    try {
      // Use repository to search games
      // This provides better search across all fields
      final searchResults = await _gameRepository.searchGames(event.query);

      emit(state.copyWith(
        status: HomeStatus.success,
        isSearching: true,
        searchQuery: event.query,
        searchResults: searchResults,
      ));
    } catch (e) {
      emit(state.copyWith(
        status: HomeStatus.failure,
        isSearching: false,
      ));
    }
  }

  void _onClearSearch(ClearSearch event, Emitter<HomeState> emit) {
    emit(state.copyWith(
      isSearching: false,
      searchQuery: '',
      searchResults: [],
    ));
  }
}
