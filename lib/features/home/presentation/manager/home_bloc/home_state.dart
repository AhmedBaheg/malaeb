import 'package:malaeb/features/home/domain/entities/pitch_category.dart';
import 'package:malaeb/features/home/domain/entities/pitch_entity.dart';

sealed class HomeState {
  const HomeState();
}

final class HomeInitialState extends HomeState {
  const HomeInitialState();
}

final class HomeLoadingState extends HomeState {
  const HomeLoadingState();
}

final class HomeLoadedState extends HomeState {
  const HomeLoadedState({
    required this.selectedCategory,
    required this.filteredPitches,
    this.totalCount = 0,
    this.isLoadingCategory = false,
  });

  final PitchCategory selectedCategory;
  final List<PitchEntity> filteredPitches;
  final int totalCount;
  final bool isLoadingCategory;
}

final class HomeErrorState extends HomeState {
  const HomeErrorState(
    this.message, {
    this.category = PitchCategory.outdoor,
  });

  final String message;
  final PitchCategory category;
}
