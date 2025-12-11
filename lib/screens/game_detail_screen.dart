import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/game_item.dart';
import '../gen/colors.gen.dart';
import '../repositories/game_repository.dart';

class GameDetailScreen extends StatefulWidget {
  final GameItem gameItem;
  final GameRepository gameRepository;

  const GameDetailScreen({
    super.key,
    required this.gameItem,
    required this.gameRepository,
  });

  @override
  State<GameDetailScreen> createState() => _GameDetailScreenState();
}

class _GameDetailScreenState extends State<GameDetailScreen>
    with TickerProviderStateMixin {
  final TextEditingController _reviewController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _showGameNameInNav = false;
  bool _isSubmittingReview = false;

  // Animation controllers for hover effects
  late AnimationController _addToCartHoverController;
  late AnimationController _submitHoverController;
  late Animation<double> _addToCartScaleAnimation;
  late Animation<double> _submitScaleAnimation;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);

    // Initialize animation controllers
    _addToCartHoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _submitHoverController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _addToCartScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _addToCartHoverController,
      curve: Curves.easeInOut,
    ));

    _submitScaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _submitHoverController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _reviewController.dispose();
    _scrollController.dispose();
    _addToCartHoverController.dispose();
    _submitHoverController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Show game name in navigation when scrolled past the cover section (512px)
    final shouldShow = _scrollController.offset > 400;
    if (shouldShow != _showGameNameInNav) {
      setState(() {
        _showGameNameInNav = shouldShow;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final statistics = widget.gameItem.statistics;
    final isPositive = statistics.positiveReviews >= statistics.negativeReviews;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Main scrollable content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                // Spacer for navigation bar
                const SizedBox(height: 80),

                // Cover and Game Info
                _buildCoverSection(isPositive),

                // Reviews Section
                _buildReviewsSection(),
              ],
            ),
          ),

          // Sticky Navigation Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: _buildNavigationBar(),
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationBar() {
    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () {
                  context.go('/');
                },
                icon: const Icon(
                  Icons.arrow_back,
                  color: AppColors.gray9,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              const Text(
                'ISTeam Reviews',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w900, // Extra bold
                  color: AppColors.gray9,
                ),
              ),
              if (_showGameNameInNav) ...[
                const SizedBox(width: 16),
                Text(
                  '• ${widget.gameItem.name}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.gray7,
                  ),
                ),
              ],
            ],
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Implement login/register functionality
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.cyberYellow,
              foregroundColor: AppColors.neonBlue,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
            child: const Text('Login/Register'),
          ),
        ],
      ),
    );
  }

  Widget _buildCoverSection(bool isPositive) {
    return Container(
      height: 512,
      width: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(widget.gameItem.image),
          fit: BoxFit.cover,
        ),
      ),
      child: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Container(
            color: Colors.black.withOpacity(0.6),
            padding: const EdgeInsets.all(50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Game Image (300x300)
                    Container(
                      width: 300,
                      height: 300,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          widget.gameItem.image,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.image_not_supported,
                                color: Colors.grey,
                                size: 80,
                              ),
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(width: 50),

                    // Central Part - Name and Description
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.gameItem.name,
                            style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 4,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            widget.gameItem.description,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.normal,
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  color: Colors.black,
                                  blurRadius: 2,
                                ),
                              ],
                            ),
                            maxLines: 6,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 50),

                    // Right Side - Review and Statistics
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.cottonCandy.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Star icon and average rating
                          Row(
                            children: [
                              const Icon(
                                Icons.star_rate_rounded,
                                color: AppColors.cyberYellow,
                                size: 32,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                widget.gameItem.statistics.averageRating
                                    .toStringAsFixed(1),
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.cyberYellow,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.5),
                                      blurRadius: 2,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Total reviews
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: widget.gameItem.statistics.totalReviews
                                      .toString(),
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        color: Colors.white,
                                        blurRadius: 1,
                                      ),
                                    ],
                                  ),
                                ),
                                const TextSpan(
                                  text: ' reviews',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.normal,
                                    color: Colors.white,
                                    shadows: [
                                      Shadow(
                                        color: Colors.white,
                                        blurRadius: 1,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // Positive/Negative indicator
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: isPositive ? Colors.green : Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              (isPositive ? 'Positive' : 'Negative')
                                  .toUpperCase(),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 50),

                // Add to Cart Button
                AnimatedBuilder(
                  animation: _addToCartScaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _addToCartScaleAnimation.value,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          boxShadow: _addToCartHoverController.value > 0.1
                              ? [
                                  BoxShadow(
                                    color:
                                        AppColors.cyberYellow.withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 2,
                                    offset: const Offset(0, 8),
                                  ),
                                ]
                              : [],
                        ),
                        child: SizedBox(
                          height: 60,
                          child: MouseRegion(
                            onEnter: (_) => _addToCartHoverController.forward(),
                            onExit: (_) => _addToCartHoverController.reverse(),
                            child: ElevatedButton(
                              onPressed: () {
                                // TODO: Implement add to cart functionality
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        '${widget.gameItem.name} added to cart!'),
                                    backgroundColor: AppColors.cyberYellow,
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.cyberYellow,
                                foregroundColor: AppColors.neonBlue,
                                minimumSize: const Size(300, 60),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                                elevation: 4,
                              ),
                              child: const Text(
                                'Add to Cart',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReviewsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 50),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Side - List of Reviews
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Reviews',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: AppColors.gray9,
                  ),
                ),
                const SizedBox(height: 24),
                ...widget.gameItem.reviews
                    .map((review) => _buildReviewItem(review)),
              ],
            ),
          ),

          const SizedBox(width: 50),

          // Right Side - Write New Review
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Write your review here:',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.gray9,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _reviewController,
                  maxLines: 4,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                    color: AppColors.gray9,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Share your thoughts about this game...',
                    hintStyle: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.normal,
                      color: AppColors.gray6,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.gray4),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: AppColors.cyberYellow, width: 2),
                    ),
                    contentPadding: const EdgeInsets.all(16),
                  ),
                ),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: AnimatedBuilder(
                    animation: _submitScaleAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: _submitScaleAnimation.value,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: _submitHoverController.value > 0.1
                                ? [
                                    BoxShadow(
                                      color: AppColors.cyberYellow
                                          .withOpacity(0.3),
                                      blurRadius: 15,
                                      spreadRadius: 1,
                                      offset: const Offset(0, 6),
                                    ),
                                  ]
                                : [],
                          ),
                          child: MouseRegion(
                            onEnter: (_) => _submitHoverController.forward(),
                            onExit: (_) => _submitHoverController.reverse(),
                            child: ElevatedButton(
                              onPressed: _isSubmittingReview
                                  ? null
                                  : () => _submitReview(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.cyberYellow,
                                foregroundColor: AppColors.neonBlue,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 32, vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: _isSubmittingReview
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        color: AppColors.neonBlue,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text(
                                      'Submit',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Submits a new review using the mock API service
  /// This simulates: POST /games/{id}/reviews
  Future<void> _submitReview() async {
    final reviewText = _reviewController.text.trim();

    if (reviewText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please write a review before submitting'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      _isSubmittingReview = true;
    });

    try {
      // Call the mock API service to submit review
      final response = await widget.gameRepository.submitReview(
        gameId: widget.gameItem.id,
        reviewText: reviewText,
        rating: 5, // Default rating, could be made dynamic
      );

      if (response['success'] == true) {
        _reviewController.clear();

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${response['message']}\nYour review will be analyzed by our ML model!',
              ),
              backgroundColor: Colors.green,
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to submit review: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmittingReview = false;
        });
      }
    }
  }

  Widget _buildReviewItem(Review review) {
    Color labelColor;
    switch (review.label.toLowerCase()) {
      case 'positive':
        labelColor = Colors.green;
        break;
      case 'negative':
        labelColor = Colors.red;
        break;
      default:
        labelColor = AppColors.gray6;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Avatar
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: AppColors.gray2, // Using powder blue equivalent
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.neonBlue,
              size: 32,
            ),
          ),

          const SizedBox(width: 16),

          // User ID and Comment
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'User ${review.userId}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.gray9,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  review.comment,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                    color: AppColors.gray9,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          // Rating and Label
          Container(
            width: 120,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.gray1,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.star_rate_rounded,
                      color: AppColors.cyberYellow,
                      size: 20,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      review.rating.toString(),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.cyberYellow,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  review.label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.normal,
                    color: labelColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
