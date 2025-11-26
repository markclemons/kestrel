import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'auth_event.dart';
import 'auth_state.dart';

@injectable

/// Bloc responsible for authentication flows (login/logout).
class AuthBloc extends Bloc<AuthEvent, AuthState> {
  /// Creates an [AuthBloc] with the initial state.
  AuthBloc() : super(const AuthInitial()) {
    on<LoginRequested>(_onLoginRequested);
    on<LogoutRequested>(_onLogoutRequested);
  }

  Future<void> _onLoginRequested(
    LoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      // TODO: Implement actual authentication logic
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call

      // For demo purposes, accept any non-empty credentials
      if (event.email.isNotEmpty && event.password.isNotEmpty) {
        emit(const AuthAuthenticated(userId: 'demo-user-id'));
      } else {
        emit(const AuthError(message: 'Please enter valid credentials'));
      }
    } on Exception catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());

    try {
      // TODO: Implement actual logout logic
      await Future.delayed(const Duration(milliseconds: 500));
      emit(const AuthInitial());
    } on Exception catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }
}
