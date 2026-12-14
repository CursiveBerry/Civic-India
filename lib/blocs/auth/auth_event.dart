part of 'auth_bloc.dart';

sealed class AuthEvent {}

final class AuthLoginPressed extends AuthEvent {
  final String email;
  final String password;

  AuthLoginPressed({required this.email, required this.password});
}
