import 'package:civic_indian/blocs/auth/auth_bloc.dart';
import 'package:civic_indian/screens/login_screen.dart';
import 'package:civic_indian/widgets/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const CivicIndia());
}

class CivicIndia extends StatelessWidget {
  const CivicIndia({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(),
      child: MaterialApp(
        theme: ThemeData(
          textTheme: const TextTheme(
            bodyLarge: TextStyle(
              color: kText,
              fontSize: 32,
              fontWeight: FontWeight(800),
            ),
            bodyMedium: TextStyle(
              color: kText,
              fontSize: 24,
              fontWeight: FontWeight(600),
            ),
            bodySmall: TextStyle(
              color: kTextMuted,
              fontSize: 16,
              fontWeight: FontWeight(500),
            ),
          ),
        ),
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
