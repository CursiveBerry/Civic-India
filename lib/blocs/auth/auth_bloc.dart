import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_state.dart';
part 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthLoginPressed>((event, emit) async {
      emit(AuthLoading());
      try {
        final email = event.email;
        final password = event.password;

        if (password.length < 8) {
          return emit(AuthFailure('Password length must be more than 8.'));
        }
        if (!email.contains('@')) {
          return emit(AuthFailure('Enter valid email'));
        }
        await Future.delayed(Duration(seconds: 2));
        return emit(AuthSuccess());
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });
  }
}
