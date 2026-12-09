import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/use_cases/create_account_use_case.dart';
import '../../domain/use_cases/sign_in_use_case.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// Coordinates sign-in and account creation flows via Bloc events.
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required SignInUseCase signInUseCase,
    required CreateAccountUseCase createAccountUseCase,
  }) : this._internal(signInUseCase, createAccountUseCase);

  AuthBloc._internal(this._signInUseCase, this._createAccountUseCase)
    : super(const AuthInitial()) {
    on<AuthSignInSubmitted>(_onSignInSubmitted);
    on<AuthCreateAccountSubmitted>(_onCreateAccountSubmitted);
  }

  final SignInUseCase _signInUseCase;
  final CreateAccountUseCase _createAccountUseCase;

  Future<void> _onSignInSubmitted(
    AuthSignInSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await _signInUseCase(
        phoneNumber: event.phoneNumber,
        password: event.password,
      );
      emit(AuthSuccess(user));
    } on AuthException catch (error) {
      emit(AuthFailure(error.reason));
    }
  }

  Future<void> _onCreateAccountSubmitted(
    AuthCreateAccountSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final user = await _createAccountUseCase(
        fullName: event.fullName,
        phoneNumber: event.phoneNumber,
        password: event.password,
      );
      emit(AuthSuccess(user));
    } on AuthException catch (error) {
      emit(AuthFailure(error.reason));
    }
  }
}
