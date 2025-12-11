import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadGames extends HomeEvent {}

class SearchGames extends HomeEvent {
  final String query;

  SearchGames(this.query);

  @override
  List<Object?> get props => [query];
}

class ClearSearch extends HomeEvent {}
