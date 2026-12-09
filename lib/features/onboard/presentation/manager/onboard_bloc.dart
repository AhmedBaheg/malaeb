import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/onboard_destination.dart';
import '../../domain/use_cases/complete_onboard_use_case.dart';
import 'onboard_event.dart';
import 'onboard_state.dart';

/// Manages onboarding user actions and completion transitions via events.
class OnboardBloc extends Bloc<OnboardEvent, OnboardState> {
  OnboardBloc(this._completeOnboard) : super(const OnboardInitial()) {
    on<OnboardGetStartedPressed>(_onGetStartedPressed);
    on<OnboardExistingAccountPressed>(_onExistingAccountPressed);
  }

  final CompleteOnboardUseCase _completeOnboard;

  Future<void> _onGetStartedPressed(
    OnboardGetStartedPressed event,
    Emitter<OnboardState> emit,
  ) async {
    await _completeOnboard();
    emit(const OnboardNavigate(OnboardDestination.getStarted));
  }

  Future<void> _onExistingAccountPressed(
    OnboardExistingAccountPressed event,
    Emitter<OnboardState> emit,
  ) async {
    await _completeOnboard();
    emit(const OnboardNavigate(OnboardDestination.existingAccount));
  }
}
