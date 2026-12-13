import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/splash/domain/entities/splash_destination.dart';
import 'package:malaeb/features/splash/domain/use_cases/resolve_splash_destination_use_case.dart';

import 'splash_event.dart';
import 'splash_state.dart';

/// Coordinates the splash loading duration and initial route resolution.
@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final ResolveSplashDestinationUseCase _resolveSplashDestinationUseCase;

  SplashBloc({required this._resolveSplashDestinationUseCase})
    : super(const SplashInitial()) {
    on<SplashStarted>(_onStarted);
  }

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(const SplashLoading());
    final result = await _resolveSplashDestinationUseCase();
    if (result is Success<SplashDestination>) {
      emit(SplashNavigate(result.data));
    } else if (result is Failure<SplashDestination>) {
      emit(SplashError(result.errorMessage));
    }
  }
}
