part of 'auth_bloc.dart';

sealed class AuthEvent {}

final class AuthLoginPressed extends AuthEvent {
  final String email;
  final String password;

  AuthLoginPressed({required this.email, required this.password});
}

final class AuthSignupPressed extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String city;

  AuthSignupPressed({
    required this.name,
    required this.email,
    required this.password,
    required this.city,
  });
}
