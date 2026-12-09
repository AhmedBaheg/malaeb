import '../../domain/entities/home_data.dart';
import '../../domain/entities/pitch_category.dart';
import '../../domain/entities/pitch_entity.dart';

/// Base state for [HomeBloc].
sealed class HomeState {
  const HomeState();
}

/// Initial state before home data has been loaded.
final class HomeInitial extends HomeState {
  const HomeInitial();
}

/// Emitted while loading home offers and pitches.
final class HomeLoading extends HomeState {
  const HomeLoading();
}

/// Emitted when home offers, pitches, and active category filter are ready.
final class HomeLoaded extends HomeState {
  const HomeLoaded({
    required this.data,
    required this.selectedCategory,
    required this.filteredPitches,
  });

  final HomeData data;
  final PitchCategory selectedCategory;
  final List<PitchEntity> filteredPitches;
}

/// Emitted when loading home data fails.
final class HomeError extends HomeState {
  const HomeError(this.message);

  final String message;
}
