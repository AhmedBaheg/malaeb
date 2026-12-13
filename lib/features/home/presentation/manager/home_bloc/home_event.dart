import 'package:malaeb/features/home/domain/entities/pitch_category.dart';

/// Base event class for [HomeBloc].
sealed class HomeEvent {
  const HomeEvent();
}

/// Dispatched when the home screen initializes.
final class HomeStarted extends HomeEvent {
  const HomeStarted({this.category = PitchCategory.outdoor});

  final PitchCategory category;
}

/// Dispatched when the user switches between Outdoor and Indoor pitch chips.
final class HomeCategorySelected extends HomeEvent {
  const HomeCategorySelected(this.category);

  final PitchCategory category;
}
