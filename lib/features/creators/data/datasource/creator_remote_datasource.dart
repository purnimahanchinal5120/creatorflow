import 'package:dio/dio.dart';

import '../models/creator_model.dart';

class CreatorRemoteDatasource {

  final Dio dio = Dio();

  Future<List<CreatorModel>> getCreators(
      int page) async {

    try {

      /// Example API Integration using Dio
      ///
      /// In production:
      ///
      /// final response = await dio.get(
      ///   'https://api.example.com/creators',
      ///   queryParameters: {
      ///     'page': page,
      ///   },
      /// );
      ///
      /// final data = response.data as List;
      ///
      /// return data
      ///     .map((e) => CreatorModel.fromJson(e))
      ///     .toList();

      await Future.delayed(
        const Duration(seconds: 1),
      );

      // Mock Pagination
      if (page > 3) {
        return [];
      }

      final names = [
        "Alex Johnson",
        "Emma Wilson",
        "Michael Lee",
        "Sophia Brown",
        "David Smith",
        "Olivia Taylor",
        "Daniel Clark",
        "Ava Martinez",
        "James Anderson",
        "Mia Thomas",
      ];

      final categories = [
        "Tech",
        "Fashion",
        "Gaming",
        "Fitness",
        "Travel",
        "Food",
        "Lifestyle",
        "Education",
        "Finance",
        "Photography",
      ];

      final ratings = [
        4.9,
        4.8,
        4.7,
        4.6,
        4.5,
        4.9,
        4.8,
        4.7,
        4.6,
        4.5,
      ];

      final prices = [
        2500,
        3500,
        4500,
        5500,
        6500,
        3000,
        4000,
        5000,
        6000,
        7000,
      ];

      return List.generate(
        10,
            (index) => CreatorModel(
          id: '${page}_$index',
          name: names[index],
          category: categories[index],
          followers: 50000 + (index * 25000),
          rating: ratings[index],
          price: prices[index].toDouble(),
          imageUrl:
          'https://i.pravatar.cc/300?img=${index + page}',
          bio:
          "Professional content creator specializing in engaging brand campaigns, product reviews, and social media growth strategies.",
        ),
      );

    } on DioException catch (e) {

      throw Exception(
        'Failed to fetch creators: ${e.message}',
      );

    } catch (e) {

      throw Exception(
        'Unexpected error: $e',
      );
    }
  }
}