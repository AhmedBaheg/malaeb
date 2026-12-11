import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:malaeb/core/result/result.dart';
import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';
import 'package:malaeb/features/auth/domain/use_cases/sign_out_use_case.dart';

import '../../domain/use_cases/create_account_use_case.dart';
import '../../domain/use_cases/sign_in_use_case.dart';
import 'auth_event.dart';
import 'auth_state.dart';

@injectable
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInUseCase _signInUseCase;
  final CreateAccountUseCase _createAccountUseCase;
  final SignOutUseCase _signOutUseCase;

  AuthBloc({
    required this._signInUseCase,
    required this._createAccountUseCase,
    required this._signOutUseCase,
  }) : super(const AuthInitialState()) {
    on<AuthSignInSubmitted>(_onSignInSubmitted);
    on<AuthCreateAccountSubmitted>(_onCreateAccountSubmitted);
    on<AuthSignOutSubmitted>(_onSignOutSubmitted);
  }

  Future<void> _onSignInSubmitted(
    AuthSignInSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());

    final result = await _signInUseCase(
      phoneNumber: event.phoneNumber,
      password: event.password,
    );

    if (result is Success<AuthUserEntity>) {
      emit(AuthSuccessState(userEntity: result.data));
    } else if (result is Failure<AuthUserEntity>) {
      emit(AuthFailureState(errorMessage: result.errorMessage));
    }
  }

  Future<void> _onCreateAccountSubmitted(
    AuthCreateAccountSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());

    final result = await _createAccountUseCase(
      fullName: event.fullName,
      phoneNumber: event.phoneNumber,
      password: event.password,
    );

    if (result is Success<AuthUserEntity>) {
      emit(AuthSuccessState(userEntity: result.data));
    } else if (result is Failure<AuthUserEntity>) {
      emit(AuthFailureState(errorMessage: result.errorMessage));
    }
  }

  Future<void> _onSignOutSubmitted(
    AuthSignOutSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());
    final result = await _signOutUseCase();
    if (result is Success<void>) {
      emit(const AuthInitialState());
    } else if (result is Failure<void>) {
      emit(AuthFailureState(errorMessage: result.errorMessage));
    }
  }
}
