// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GameItem _$GameItemFromJson(Map<String, dynamic> json) => GameItem(
      id: json['_id'] as String,
      name: json['name'] as String,
      abbreviation: json['abbreviation'] as String,
      genre: json['genre'] as String,
      releaseYear: (json['release_year'] as num).toInt(),
      developer: json['developer'] as String,
      platforms:
          (json['platforms'] as List<dynamic>).map((e) => e as String).toList(),
      image: json['image'] as String,
      description: json['description'] as String,
      reviews: (json['reviews'] as List<dynamic>)
          .map((e) => Review.fromJson(e as Map<String, dynamic>))
          .toList(),
      statistics:
          Statistics.fromJson(json['statistics'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GameItemToJson(GameItem instance) => <String, dynamic>{
      '_id': instance.id,
      'name': instance.name,
      'abbreviation': instance.abbreviation,
      'genre': instance.genre,
      'release_year': instance.releaseYear,
      'developer': instance.developer,
      'platforms': instance.platforms,
      'image': instance.image,
      'description': instance.description,
      'reviews': instance.reviews,
      'statistics': instance.statistics,
    };

Review _$ReviewFromJson(Map<String, dynamic> json) => Review(
      id: json['_id'] as String,
      userId: json['user_id'] as String,
      rating: (json['rating'] as num).toInt(),
      comment: json['comment'] as String,
      label: json['label'] as String,
    );

Map<String, dynamic> _$ReviewToJson(Review instance) => <String, dynamic>{
      '_id': instance.id,
      'user_id': instance.userId,
      'rating': instance.rating,
      'comment': instance.comment,
      'label': instance.label,
    };

Statistics _$StatisticsFromJson(Map<String, dynamic> json) => Statistics(
      averageRating: (json['average_rating'] as num).toDouble(),
      totalReviews: (json['total_reviews'] as num).toInt(),
      positiveReviews: (json['positive_reviews'] as num).toInt(),
      negativeReviews: (json['negative_reviews'] as num).toInt(),
    );

Map<String, dynamic> _$StatisticsToJson(Statistics instance) =>
    <String, dynamic>{
      'average_rating': instance.averageRating,
      'total_reviews': instance.totalReviews,
      'positive_reviews': instance.positiveReviews,
      'negative_reviews': instance.negativeReviews,
    };
