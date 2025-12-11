import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/home_bloc.dart';
import '../blocs/home_event.dart';
import '../blocs/home_state.dart';
import '../widgets/game_item_card.dart';
import '../widgets/search_result_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  late AnimationController _gradientAnimationController;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadGames());
    _searchController.addListener(_onSearchChanged);

    _gradientAnimationController = AnimationController(
      duration: const Duration(seconds: 8),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _gradientAnimationController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    if (query.isEmpty) {
      context.read<HomeBloc>().add(ClearSearch());
    } else {
      context.read<HomeBloc>().add(SearchGames(query));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state.status == HomeStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == HomeStatus.failure) {
            return const Center(
              child: Text('Failed to load games'),
            );
          }

          return CustomScrollView(
            slivers: [
              // SliverAppBar with FlexibleSpaceBar
              SliverAppBar(
                expandedHeight: 360,
                collapsedHeight: 80,
                pinned: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                flexibleSpace: LayoutBuilder(
                  builder: (context, constraints) {
                    // Calculate collapse ratio (0.0 = fully expanded, 1.0 = fully collapsed)
                    final collapseRatio =
                        (360 - constraints.maxHeight) / (360 - 80);
                    final clampedRatio = collapseRatio.clamp(0.0, 1.0);

                    return Stack(
                      children: [
                        // Always present animated gradient background
                        AnimatedBuilder(
                          animation: _gradientAnimationController,
                          builder: (context, child) {
                            return Container(
                              width: double.infinity,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  stops: const [0.0, 0.35, 1.0],
                                  colors: _getAnimatedGradientColors(),
                                ),
                              ),
                            );
                          },
                        ),
                        // Content that changes based on collapse state
                        _buildFlexibleContent(clampedRatio),
                      ],
                    );
                  },
                ),
                // Login/Register button in app bar
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 24),
                    child: _buildHoverButton(
                      onPressed: () {
                        // TODO: Implement login/register functionality
                      },
                      child: const Text('Login/Register'),
                      backgroundColor: Colors.white.withOpacity(0.2),
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
              // Content area
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width *
                      0.125, // Center 75% width
                  vertical: 24,
                ),
                sliver: state.isSearching
                    ? _buildSearchResultsSliver(state.searchResults)
                    : _buildGameGridSliver(state.games),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFlexibleContent(double collapseRatio) {
    // When fully expanded (collapseRatio = 0), show full content
    // When fully collapsed (collapseRatio = 1), show compact search bar

    if (collapseRatio < 0.8) {
      // Expanded state - show full title and search box
      return Center(
        child: SizedBox(
          width: MediaQuery.of(context).size.width * 0.75,
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40), // Account for app bar
                // Title - fade out as we collapse
                Opacity(
                  opacity: (1.0 - (collapseRatio / 0.8)).clamp(0.0, 1.0),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      'ISTeam Reviews, place you can find your appealing games',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Search Box
                _buildSearchBox(height: 60),
              ],
            ),
          ),
        ),
      );
    } else {
      // Collapsed state - show compact search bar
      final width = MediaQuery.of(context).size.width;
      return Positioned(
        left: width * 0.125,
        right: width * 0.125, // Leave space for login button
        top: 10,
        child: _buildSearchBox(height: 60),
      );
    }
  }

  Widget _buildSearchBox({required double height}) {
    return Container(
      height: height,
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white.withOpacity(0.2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: TextField(
              controller: _searchController,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
              decoration: const InputDecoration(
                hintText: 'Name your interesting game here...',
                hintStyle: TextStyle(
                  color: Colors.white70,
                  fontSize: 18,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 20,
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: Colors.white70,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Color> _getAnimatedGradientColors() {
    final animation = _gradientAnimationController.value;
    const baseColors = [
      [Color(0xFF020024), Color(0xFF090979), Color(0xFF00D4FF)],
      [Color(0xFF1e3c72), Color(0xFF2a5298), Color(0xFF00D4FF)],
      [Color(0xFF667eea), Color(0xFF764ba2), Color(0xFFf093fb)],
      [Color(0xFF4facfe), Color(0xFF00f2fe), Color(0xFF43e97b)],
      [Color(0xFF8360c3), Color(0xFF2ebf91), Color(0xFF00D4FF)],
    ];

    final colorIndex =
        (animation * baseColors.length).floor() % baseColors.length;
    final nextColorIndex = (colorIndex + 1) % baseColors.length;
    final t = (animation * baseColors.length) - colorIndex;

    return [
      Color.lerp(baseColors[colorIndex][0], baseColors[nextColorIndex][0], t)!,
      Color.lerp(baseColors[colorIndex][1], baseColors[nextColorIndex][1], t)!,
      Color.lerp(baseColors[colorIndex][2], baseColors[nextColorIndex][2], t)!,
    ];
  }

  Widget _buildGameGridSliver(List<dynamic> games) {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate(
        (context, index) => GameItemCard(gameItem: games[index]),
        childCount: games.length,
      ),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
      ),
    );
  }

  Widget _buildSearchResultsSliver(List<dynamic> searchResults) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) => SearchResultItem(gameItem: searchResults[index]),
        childCount: searchResults.length,
      ),
    );
  }

  Widget _buildHoverButton({
    required VoidCallback onPressed,
    required Widget child,
    Color? backgroundColor,
    Color? foregroundColor,
  }) {
    return _HoverButton(
      onPressed: onPressed,
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      child: child,
    );
  }
}

class _HoverButton extends StatefulWidget {
  final VoidCallback onPressed;
  final Widget child;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const _HoverButton({
    required this.onPressed,
    required this.child,
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController;
  late Animation<double> _scaleAnimation;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(
      parent: _hoverController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _hoverController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _hoverController.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _hoverController.reverse();
      },
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              decoration: BoxDecoration(
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : null,
              ),
              child: ElevatedButton(
                onPressed: widget.onPressed,
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.backgroundColor,
                  foregroundColor: widget.foregroundColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: widget.child,
              ),
            ),
          );
        },
      ),
    );
  }
}
