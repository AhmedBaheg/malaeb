import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pitch_category.dart';
import '../../domain/use_cases/get_home_data_use_case.dart';
import 'home_event.dart';
import 'home_state.dart';

/// Manages home feed loading and category chip filtering via Bloc events.
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getHomeDataUseCase) : super(const HomeInitial()) {
    on<HomeStarted>(_onStarted);
    on<HomeCategorySelected>(_onCategorySelected);
  }

  final GetHomeDataUseCase _getHomeDataUseCase;

  Future<void> _onStarted(HomeStarted event, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    try {
      final data = await _getHomeDataUseCase();
      const defaultCategory = PitchCategory.outdoor;
      final filtered = data.pitches
          .where((pitch) => pitch.category == defaultCategory)
          .toList();
      emit(
        HomeLoaded(
          data: data,
          selectedCategory: defaultCategory,
          filteredPitches: filtered,
        ),
      );
    } catch (error) {
      emit(HomeError(error.toString()));
    }
  }

  void _onCategorySelected(
    HomeCategorySelected event,
    Emitter<HomeState> emit,
  ) {
    final current = state;
    if (current is! HomeLoaded) return;
    final filtered = current.data.pitches
        .where((pitch) => pitch.category == event.category)
        .toList();
    emit(
      HomeLoaded(
        data: current.data,
        selectedCategory: event.category,
        filteredPitches: filtered,
      ),
    );
  }
}
