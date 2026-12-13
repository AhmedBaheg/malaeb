import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/home/domain/entities/category_pitches_entity.dart';
import 'package:malaeb/features/home/domain/entities/pitch_category.dart';
import 'package:malaeb/features/home/domain/use_cases/get_pitches_use_case.dart';

import 'home_event.dart';
import 'home_state.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetPitchesUseCase _getPitchesUseCase;
  int _activeRequestId = 0;

  HomeBloc({required this._getPitchesUseCase})
      : super(const HomeInitialState()) {
    on<HomeStarted>(_onStarted);
    on<HomeCategorySelected>(_onCategorySelected);
  }

  Future<void> _onStarted(
    HomeStarted event,
    Emitter<HomeState> emit,
  ) {
    return _loadCategoryPitches(
      event.category,
      emit,
      showFullPageLoading: true,
    );
  }

  Future<void> _onCategorySelected(
    HomeCategorySelected event,
    Emitter<HomeState> emit,
  ) {
    final currentState = state;
    if (currentState is HomeLoadedState &&
        currentState.selectedCategory == event.category) {
      return Future<void>.value();
    }

    return _loadCategoryPitches(
      event.category,
      emit,
      showFullPageLoading: false,
    );
  }

  Future<void> _loadCategoryPitches(
    PitchCategory category,
    Emitter<HomeState> emit, {
    required bool showFullPageLoading,
  }) async {
    final requestId = ++_activeRequestId;

    if (showFullPageLoading ||
        state is HomeInitialState ||
        state is HomeLoadingState ||
        state is HomeErrorState) {
      emit(const HomeLoadingState());
    } else {
      emit(
        HomeLoadedState(
          selectedCategory: category,
          filteredPitches: const [],
          totalCount: 0,
          isLoadingCategory: true,
        ),
      );
    }

    final result = await _getPitchesUseCase(category: category);

    // Ignore an older response if the user selected another category meanwhile.
    if (emit.isDone || requestId != _activeRequestId) return;

    if (result is Success<CategoryPitchesEntity>) {
      final data = result.data;
      emit(
        HomeLoadedState(
          selectedCategory: data.category,
          filteredPitches: data.pitches,
          totalCount: data.count,
        ),
      );
    } else if (result is Failure<CategoryPitchesEntity>) {
      emit(HomeErrorState(result.errorMessage, category: category));
    }
  }
}
