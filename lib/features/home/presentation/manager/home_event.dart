import '../../domain/entities/pitch_category.dart';

/// Base event for [HomeBloc].
sealed class HomeEvent {
  const HomeEvent();
}

/// Dispatched when the home screen initializes.
final class HomeStarted extends HomeEvent {
  const HomeStarted();
}

/// Dispatched when the user switches between Outdoor and Indoor pitch chips.
final class HomeCategorySelected extends HomeEvent {
  const HomeCategorySelected(this.category);

  final PitchCategory category;
}
