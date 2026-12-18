import 'package:civic_indian/blocs/auth/auth_bloc.dart';
import 'package:civic_indian/screens/community_board.dart';
import 'package:civic_indian/screens/signup_screen.dart';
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
  final TextEditingController emailEditingController = TextEditingController();
  final TextEditingController passwordEditingController =
      TextEditingController();

  @override
  void dispose() {
    emailEditingController.dispose();
    passwordEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.widthOf(context);
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                state.error,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall!.copyWith(color: kCard, fontSize: 12),
              ),
              backgroundColor: kAccent,
              duration: Duration(seconds: 2),
            ),
          );
        }

        if (state is AuthSuccess) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => CommunityBoard()),
          );
        }
      },
      builder: (context, state) {
        if (state is AuthLoading) {
          return Scaffold(
            backgroundColor: kBackground,
            body: Center(child: CircularProgressIndicator(color: kPrimary)),
          );
        }

        return Scaffold(
          backgroundColor: kBackground,
          body: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.only(
              left: 8,
              right: 8,
              top: 8,
              bottom: MediaQuery.of(context).viewInsets.bottom
            ),
            child: Center(
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 32),
                    Text(
                      "Welcome Back",
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Login to see what's happening in your city",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 32),
                    loginOptionCardBuilder('Google', 'G', screenWidth),
                    const SizedBox(height: 4),
                    loginOptionCardBuilder('Apple', 'A', screenWidth),
                    const SizedBox(height: 32),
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
                    const SizedBox(height: 32),
                
                    // Email slot
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!,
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
                            ).textTheme.bodyMedium!,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                
                    // Password slot
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Password',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!,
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
                                    isPasswordInvisible =
                                        !isPasswordInvisible;
                                  });
                                },
                              ),
                            ),
                            showCursor: false,
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!,
                            keyboardType: TextInputType.visiblePassword,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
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
                    const SizedBox(height: 56),
                
                    ElevatedButton(
                      onPressed: () {
                        context.read<AuthBloc>().add(
                          AuthLoginPressed(
                            email: emailEditingController.text.trim(),
                            password: passwordEditingController.text,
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
                    const SizedBox(height: 16),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignupScreen(),
                          ),
                        );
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
      },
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
            ).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
