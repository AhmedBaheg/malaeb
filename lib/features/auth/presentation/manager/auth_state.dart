import 'package:malaeb/features/auth/domain/entities/auth_user_entity.dart';

sealed class AuthState {
  const AuthState();
}

final class AuthInitialState extends AuthState {
  const AuthInitialState();
}

final class AuthLoadingState extends AuthState {
  const AuthLoadingState();
}

final class AuthSuccessState extends AuthState {
  const AuthSuccessState({required this.userEntity});

  final AuthUserEntity userEntity;
}

final class AuthFailureState extends AuthState {
  const AuthFailureState({required this.errorMessage});

  final String errorMessage;
}
