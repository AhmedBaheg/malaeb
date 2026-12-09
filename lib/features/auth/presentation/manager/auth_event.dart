/// Base event for [AuthBloc].
sealed class AuthEvent {
  const AuthEvent();
}

/// Dispatched when the user submits the Sign In form.
final class AuthSignInSubmitted extends AuthEvent {
  const AuthSignInSubmitted({
    required this.phoneNumber,
    required this.password,
  });

  final String phoneNumber;
  final String password;
}

/// Dispatched when the user submits the Create Account form.
final class AuthCreateAccountSubmitted extends AuthEvent {
  const AuthCreateAccountSubmitted({
    required this.fullName,
    required this.phoneNumber,
    required this.password,
  });

  final String fullName;
  final String phoneNumber;
  final String password;
}
