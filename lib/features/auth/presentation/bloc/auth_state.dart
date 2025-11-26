import 'package:equatable/equatable.dart';

/// Base class for authentication state representation.
abstract class AuthState extends Equatable {
  /// Creates an [AuthState].
  const AuthState();

  @override
  List<Object?> get props => [];
}

/// Initial (unauthenticated) state.
class AuthInitial extends AuthState {
  /// Creates an [AuthInitial] state.
  const AuthInitial();
}

/// Loading state used while authentication operations are in progress.
class AuthLoading extends AuthState {
  /// Creates an [AuthLoading] state.
  const AuthLoading();
}

/// State representing a successful authentication.
class AuthAuthenticated extends AuthState {
  /// Creates an [AuthAuthenticated] with the given [userId].
  const AuthAuthenticated({required this.userId});

  /// The authenticated user's id.
  final String userId;

  @override
  List<Object?> get props => [userId];
}

/// State representing an authentication error.
class AuthError extends AuthState {
  /// Creates an [AuthError] with a human-readable [message].
  const AuthError({required this.message});

  /// The error message describing the failure.
  final String message;

  @override
  List<Object?> get props => [message];
}
