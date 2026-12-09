import '../../domain/entities/auth_user.dart';

/// Base state for [AuthBloc].
sealed class AuthState {
  const AuthState();
}

/// Initial idle authentication state.
final class AuthInitial extends AuthState {
  const AuthInitial();
}

/// Emitted while an authentication request is in progress.
final class AuthLoading extends AuthState {
  const AuthLoading();
}

/// Emitted when sign-in or registration succeeds.
final class AuthSuccess extends AuthState {
  const AuthSuccess(this.user);

  final AuthUser user;
}

/// Emitted when authentication fails with a domain [reason].
final class AuthFailure extends AuthState {
  const AuthFailure(this.reason);

  final AuthFailureReason reason;
}
