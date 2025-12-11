import 'package:json_annotation/json_annotation.dart';

part 'game_item.g.dart';

@JsonSerializable()
class GameItem {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String abbreviation;
  final String genre;
  @JsonKey(name: 'release_year')
  final int releaseYear;
  final String developer;
  final List<String> platforms;
  final String image;
  final String description;
  final List<Review> reviews;
  final Statistics statistics;

  GameItem({
    required this.id,
    required this.name,
    required this.abbreviation,
    required this.genre,
    required this.releaseYear,
    required this.developer,
    required this.platforms,
    required this.image,
    required this.description,
    required this.reviews,
    required this.statistics,
  });

  factory GameItem.fromJson(Map<String, dynamic> json) =>
      _$GameItemFromJson(json);
  Map<String, dynamic> toJson() => _$GameItemToJson(this);
}

@JsonSerializable()
class Review {
  @JsonKey(name: '_id')
  final String id;
  @JsonKey(name: 'user_id')
  final String userId;
  final int rating;
  final String comment;
  final String label;

  Review({
    required this.id,
    required this.userId,
    required this.rating,
    required this.comment,
    required this.label,
  });

  factory Review.fromJson(Map<String, dynamic> json) => _$ReviewFromJson(json);
  Map<String, dynamic> toJson() => _$ReviewToJson(this);
}

@JsonSerializable()
class Statistics {
  @JsonKey(name: 'average_rating')
  final double averageRating;
  @JsonKey(name: 'total_reviews')
  final int totalReviews;
  @JsonKey(name: 'positive_reviews')
  final int positiveReviews;
  @JsonKey(name: 'negative_reviews')
  final int negativeReviews;

  Statistics({
    required this.averageRating,
    required this.totalReviews,
    required this.positiveReviews,
    required this.negativeReviews,
  });

  factory Statistics.fromJson(Map<String, dynamic> json) =>
      _$StatisticsFromJson(json);
  Map<String, dynamic> toJson() => _$StatisticsToJson(this);
}
