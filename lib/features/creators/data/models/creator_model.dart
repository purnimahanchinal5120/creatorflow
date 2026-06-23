import '../../domain/entities/creator_entity.dart';

class CreatorModel extends CreatorEntity {
  const CreatorModel({
    required super.id,
    required super.name,
    required super.category,
    required super.followers,
    required super.rating,
    required super.price,
    required super.imageUrl,
    required super.bio,
  });

  factory CreatorModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return CreatorModel(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      followers: json['followers'],
      rating: json['rating'].toDouble(),
      price: json['price'].toDouble(),
      imageUrl: json['imageUrl'],
      bio: json['bio'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'followers': followers,
      'rating': rating,
      'price': price,
      'imageUrl': imageUrl,
      'bio': bio,
    };
  }
}