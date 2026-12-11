/// Base event for [AuthBloc].
sealed class AuthEvent {
  const AuthEvent();
}

final class AuthSignInSubmitted extends AuthEvent {
  const AuthSignInSubmitted({
    required this.phoneNumber,
    required this.password,
  });

  final String phoneNumber;
  final String password;
}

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

final class AuthSignOutSubmitted extends AuthEvent {
  const AuthSignOutSubmitted();
}
