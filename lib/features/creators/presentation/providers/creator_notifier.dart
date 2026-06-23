import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasource/creator_remote_datasource.dart';
import '../../data/repository/creator_repository_impl.dart';
import 'creator_state.dart';

String searchQuery = '';

final creatorProvider =
StateNotifierProvider<CreatorNotifier, CreatorState>(
      (ref) => CreatorNotifier(),
);

class CreatorNotifier
    extends StateNotifier<CreatorState> {
  CreatorNotifier()
      : super(const CreatorState()) {
    loadCreators();
  }

  final repository = CreatorRepositoryImpl(
    CreatorRemoteDatasource(),
  );

  Future<void> searchCreators(
      String query,
      ) async {
    searchQuery = query;

    state = state.copyWith(
      isLoading: true,
      page: 1,
      hasReachedEnd: false,
      hasError: false,
    );

    try {
      final data =
      await repository.getCreators(
        page: 1,
        search: query,
      );

      state = state.copyWith(
        creators: data,
        page: 1,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
      );
    }
  }

  Future<void> loadCreators() async {
    state = state.copyWith(
      isLoading: true,
      hasError: false,
      page: 1,
      hasReachedEnd: false,
    );

    try {
      final data =
      await repository.getCreators(
        page: 1,
        search: searchQuery,
      );

      state = state.copyWith(
        creators: data,
        page: 1,
        isLoading: false,
      );
    } catch (_) {
      state = state.copyWith(
        isLoading: false,
        hasError: true,
      );
    }
  }

  Future<void> loadMoreCreators() async {
    if (state.isLoadingMore ||
        state.hasReachedEnd ||
        state.isLoading) {
      return;
    }

    state = state.copyWith(
      isLoadingMore: true,
    );

    try {
      final nextPage =
          state.page + 1;

      final data =
      await repository.getCreators(
        page: nextPage,
        search: searchQuery,
      );

      if (data.isEmpty) {
        state = state.copyWith(
          isLoadingMore: false,
          hasReachedEnd: true,
        );

        return;
      }

      state = state.copyWith(
        isLoadingMore: false,
        page: nextPage,
        creators: [
          ...state.creators,
          ...data,
        ],
      );
    } catch (_) {
      state = state.copyWith(
        isLoadingMore: false,
      );
    }
  }
}