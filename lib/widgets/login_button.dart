import 'package:civic_indian/blocs/auth/auth_bloc.dart';
import 'package:civic_indian/widgets/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.widthOf(context);
    return ElevatedButton(
      onPressed: () {
        context.read<AuthBloc>().add(AuthLoginPressed());
      },
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
        textStyle: WidgetStatePropertyAll(
          Theme.of(context).textTheme.bodyMedium,
        ),
        minimumSize: WidgetStatePropertyAll(Size(screenWidth * .8, 48)),
        backgroundColor: WidgetStatePropertyAll(kPrimary),
        foregroundColor: WidgetStatePropertyAll(kCard),
        shape: WidgetStatePropertyAll(
          RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(12),
          ),
        ),
        elevation: WidgetStatePropertyAll(4),
      ),
      child: Text('Log in'),
    );
  }
}
