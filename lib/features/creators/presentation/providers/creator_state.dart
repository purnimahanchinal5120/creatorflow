import '../../domain/entities/creator_entity.dart';

class CreatorState {
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasError;
  final bool hasReachedEnd;

  final List<CreatorEntity> creators;

  final int page;

  const CreatorState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.hasError = false,
    this.hasReachedEnd = false,
    this.creators = const [],
    this.page = 1,
  });

  CreatorState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasError,
    bool? hasReachedEnd,
    List<CreatorEntity>? creators,
    int? page,
  }) {
    return CreatorState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore:
      isLoadingMore ?? this.isLoadingMore,
      hasError: hasError ?? this.hasError,
      hasReachedEnd:
      hasReachedEnd ?? this.hasReachedEnd,
      creators: creators ?? this.creators,
      page: page ?? this.page,
    );
  }
}