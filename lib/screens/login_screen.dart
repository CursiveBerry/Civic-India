import 'package:civic_indian/blocs/auth/auth_bloc.dart';
import 'package:civic_indian/widgets/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isPasswordInvisible = true;
  TextEditingController emailEditingController = TextEditingController();
  TextEditingController passwordEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.widthOf(context);
    return Scaffold(
      backgroundColor: kBackground,
      body: Center(
        child: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Spacer(),
                Text(
                  "Welcome Back",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  "Login to see what's happening in your city",
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 16),
                loginOptionCardBuilder('Google', 'G', screenWidth),
                SizedBox(height: 4),
                loginOptionCardBuilder('Apple', 'A', screenWidth),
                SizedBox(height: 16),
                Row(
                  children: [
                    const Expanded(child: Divider(color: kTextMuted)),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        'or use email',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    const Expanded(child: Divider(color: kTextMuted)),
                  ],
                ),
                SizedBox(height: 16),

                // Email slot
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Email',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                    ),
                    SizedBox(
                      height: 48,
                      width: screenWidth * .8,
                      child: TextFormField(
                        controller: emailEditingController,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.all(5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            gapPadding: 4,
                            borderSide: BorderSide(
                              strokeAlign: BorderSide.strokeAlignCenter,
                              color: kBorder,
                            ),
                          ),
                        ),
                        showCursor: false,
                        keyboardType: TextInputType.emailAddress,
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),

                // Password slot
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Password',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                    ),
                    SizedBox(
                      height: 48,
                      width: screenWidth * .8,
                      child: TextFormField(
                        controller: passwordEditingController,
                        obscureText: isPasswordInvisible,
                        decoration: InputDecoration(
                          contentPadding: EdgeInsets.all(5),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            gapPadding: 4,
                            borderSide: BorderSide(
                              strokeAlign: BorderSide.strokeAlignCenter,
                              color: kBorder,
                            ),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              Icons.visibility_outlined,
                              color: kPrimary,
                            ),
                            onPressed: () {
                              setState(() {
                                isPasswordInvisible = !isPasswordInvisible;
                              });
                            },
                          ),
                        ),
                        showCursor: false,
                        keyboardType: TextInputType.visiblePassword,
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Align(
                  alignment: AlignmentGeometry.centerEnd,
                  child: TextButton(
                    onPressed: () {
                      print('Forget password');
                    },
                    child: Text(
                      'Forget password?',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.copyWith(color: kPrimary),
                    ),
                  ),
                ),
                SizedBox(height: 32),

                ElevatedButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(
                      AuthLoginPressed(
                        email: emailEditingController.text.trim(),
                        password: passwordEditingController.text.trim(),
                      ),
                    );
                  },
                  style: ButtonStyle(
                    padding: WidgetStatePropertyAll(EdgeInsets.all(8)),
                    textStyle: WidgetStatePropertyAll(
                      Theme.of(context).textTheme.bodyMedium,
                    ),
                    minimumSize: WidgetStatePropertyAll(
                      Size(screenWidth * .8, 48),
                    ),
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
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    print('new account');
                  },
                  child: Text.rich(
                    style: Theme.of(context).textTheme.bodySmall,
                    TextSpan(
                      children: [
                        TextSpan(text: 'New to CivicIndia?  '),
                        TextSpan(
                          text: 'Create account',
                          style: TextStyle(color: kPrimary),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget loginOptionCardBuilder(
    String loginName,
    String imagePath,
    double screenWidth,
  ) {
    return Container(
      height: 48,
      width: (screenWidth * .72),
      decoration: BoxDecoration(
        color: kCard,
        border: Border.all(color: kBorder, width: 1.6),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'Continue with $loginName',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
