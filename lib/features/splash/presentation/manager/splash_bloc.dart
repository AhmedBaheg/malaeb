import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/resolve_splash_destination_use_case.dart';
import 'splash_event.dart';
import 'splash_state.dart';

/// Coordinates the splash loading duration and initial route resolution.
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc({
    required ResolveSplashDestinationUseCase resolveSplashDestination,
  }) : this._internal(resolveSplashDestination);

  SplashBloc._internal(this._resolveSplashDestination)
    : super(const SplashInitial()) {
    on<SplashStarted>(_onStarted);
  }

  final ResolveSplashDestinationUseCase _resolveSplashDestination;

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(const SplashLoading());
    try {
      final destination = await _resolveSplashDestination();
      emit(SplashNavigate(destination));
    } catch (error) {
      emit(SplashError(error.toString()));
    }
  }
}
