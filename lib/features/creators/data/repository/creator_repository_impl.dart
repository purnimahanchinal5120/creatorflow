import '../../domain/entities/creator_entity.dart';
import '../../domain/repository/creator_repository.dart';
import '../datasource/creator_cache_datasource.dart';
import '../datasource/creator_remote_datasource.dart';
import '../models/creator_model.dart';

class CreatorRepositoryImpl
    implements CreatorRepository {

  final CreatorRemoteDatasource datasource;

  final cacheDatasource =
  CreatorCacheDatasource();

  CreatorRepositoryImpl(
      this.datasource,
      );

  @override
  Future<List<CreatorEntity>> getCreators({
    required int page,
    String search = '',
  }) async {

    try {

      final creators =
      await datasource.getCreators(page);

      await cacheDatasource.cacheCreators(
        creators,
      );

      if (search.isEmpty) {
        return creators;
      }

      return creators
          .where(
            (creator) => creator.name
            .toLowerCase()
            .contains(
          search.toLowerCase(),
        ),
      )
          .toList();

    } catch (_) {

      final cached =
      await cacheDatasource
          .getCachedCreators();

      if (search.isEmpty) {
        return cached;
      }

      return cached
          .where(
            (creator) => creator.name
            .toLowerCase()
            .contains(
          search.toLowerCase(),
        ),
      )
          .toList();
    }
  }
}