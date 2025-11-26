import 'package:equatable/equatable.dart';

/// Base class for authentication events.
abstract class AuthEvent extends Equatable {
  /// Creates an [AuthEvent].
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

/// Event to request a login with credentials.
class LoginRequested extends AuthEvent {
  /// Creates a [LoginRequested] event with the given credentials.
  const LoginRequested({
    required this.email,
    required this.password,
  });

  /// The email address entered by the user.
  final String email;

  /// The password entered by the user.
  final String password;

  @override
  List<Object?> get props => [email, password];
}

/// Event to request logout.
class LogoutRequested extends AuthEvent {
  /// Creates a [LogoutRequested] event.
  const LogoutRequested();
}
