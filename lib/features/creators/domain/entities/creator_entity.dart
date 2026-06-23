class CreatorEntity {
  final String id;
  final String name;
  final String category;
  final int followers;
  final double rating;
  final double price;
  final String imageUrl;
  final String bio;

  const CreatorEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.followers,
    required this.rating,
    required this.price,
    required this.imageUrl,
    required this.bio,
  });
}