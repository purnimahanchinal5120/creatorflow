import '../entities/creator_entity.dart';

abstract class CreatorRepository {
  Future<List<CreatorEntity>> getCreators({
    required int page,
    String search = '',
  });
}