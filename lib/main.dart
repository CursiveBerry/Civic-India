import 'package:civic_indian/blocs/auth/auth_bloc.dart';
import 'package:civic_indian/firebase_options.dart';
import 'package:civic_indian/repositories/auth_repository.dart';
import 'package:civic_indian/screens/login_screen.dart';
import 'package:civic_indian/widgets/app_color.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const CivicIndia());
}

class CivicIndia extends StatelessWidget {
  const CivicIndia({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthBloc(authRepo: AuthRepository()),
      child: MaterialApp(
        theme: ThemeData(
          textTheme: TextTheme(
            bodyLarge: GoogleFonts.spaceGrotesk(
              color: kText,
              fontSize: 24,
              fontWeight: FontWeight(800),
            ),
            bodyMedium: GoogleFonts.spaceGrotesk(
              color: kText,
              fontSize: 16,
              fontWeight: FontWeight(600),
            ),
            bodySmall: GoogleFonts.inter(
              color: kTextMuted,
              fontSize: 12,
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
