import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'blocs/home_bloc.dart';
import 'screens/home_screen.dart';
import 'screens/game_detail_screen.dart';
import 'models/game_item.dart';
import 'services/mock_api_service.dart';
import 'repositories/game_repository.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // Initialize mock backend service layer
  final MockApiService _mockApiService = MockApiService();
  late final GameRepository _gameRepository = GameRepository(_mockApiService);

  late final GoRouter _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => BlocProvider(
          create: (context) => HomeBloc(_gameRepository),
          child: const HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/game/:id',
        builder: (context, state) {
          final gameItem = state.extra as GameItem;
          return GameDetailScreen(
            gameItem: gameItem,
            gameRepository: _gameRepository,
          );
        },
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'ISTeam Reviews',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: _router,
    );
  }
}
