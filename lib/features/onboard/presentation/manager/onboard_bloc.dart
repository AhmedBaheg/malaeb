import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/features/onboard/domain/entities/onboard_destination.dart';
import 'package:malaeb/features/onboard/domain/use_cases/complete_onboard_use_case.dart';

import 'onboard_event.dart';
import 'onboard_state.dart';

/// Manages onboarding user actions and completion transitions via events.
@injectable
class OnboardBloc extends Bloc<OnboardEvent, OnboardState> {
  final CompleteOnboardUseCase _completeOnboardUseCase;

  OnboardBloc({required this._completeOnboardUseCase})
    : super(const OnboardInitial()) {
    on<OnboardGetStartedPressed>(
      (_, emit) => _completeAndNavigate(OnboardDestination.getStarted, emit),
    );
    on<OnboardExistingAccountPressed>(
      (_, emit) =>
          _completeAndNavigate(OnboardDestination.existingAccount, emit),
    );
  }

  Future<void> _completeAndNavigate(
    OnboardDestination destination,
    Emitter<OnboardState> emit,
  ) async {
    await _completeOnboardUseCase();
    emit(OnboardNavigate(destination));
  }
}
