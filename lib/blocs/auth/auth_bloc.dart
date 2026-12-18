import 'dart:core';

import 'package:civic_indian/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';
part 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepo;
  AuthBloc({required this.authRepo}) : super(AuthInitial()) {
    on<AuthLoginPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        final email = event.email;
        final password = event.password;

        if (password.length < 8) {
          return emit(AuthFailure('Password must have atleast 8 characters.'));
        }
        if (!email.contains('@')) {
          return emit(AuthFailure('Enter valid email'));
        }
        await authRepo.login(email: email, password: password);
        return emit(AuthSuccess());
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<AuthSignupPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        final name = event.name.trim();
        final email = event.email.trim();
        final password = event.password;
        final city = event.city.trim();

        if (password.length < 8) {
          return emit(AuthFailure('Password must have atleast 8 characters.'));
        }
        if (!email.contains('@')) {
          return emit(AuthFailure('Enter valid email'));
        }
        if (city.isEmpty) {
          return emit(AuthFailure('Please enter your city name'));
        }
        await authRepo.signup(email: email, password: password);
        emit(AuthSuccess());
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}
