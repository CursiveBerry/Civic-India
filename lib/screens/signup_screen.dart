import 'package:civic_indian/blocs/auth/auth_bloc.dart';
import 'package:civic_indian/screens/community_board.dart';
import 'package:civic_indian/widgets/app_color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool isPasswordInvisible = true;
  TextEditingController emailEditingController = TextEditingController();
  TextEditingController passwordEditingController = TextEditingController();
  TextEditingController nameEditingController = TextEditingController();
  TextEditingController cityEditingController = TextEditingController();

  @override
  void dispose() {
    emailEditingController.dispose();
    passwordEditingController.dispose();
    nameEditingController.dispose();
    cityEditingController.dispose();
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
              content: Text(state.error),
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
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SafeArea(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 32),
                  Text(
                    "Join your city",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Text(
                    "Report issues, back your neighbours, get fixes done ...",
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

                  // Name Slot
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Full name',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      SizedBox(
                        height: 48,
                        width: screenWidth * .8,
                        child: TextFormField(
                          controller: nameEditingController,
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
                          keyboardType: TextInputType.name,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  //Email slot
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Email',
                        style: Theme.of(context).textTheme.bodyMedium,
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
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),

                  // Password slot
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Password',
                        style: Theme.of(context).textTheme.bodyMedium,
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
                          keyboardType: TextInputType.visiblePassword,
                          showCursor: false,
                          style: Theme.of(context).textTheme.bodyMedium,
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),

                  // City slot
                  SizedBox(
                    width: screenWidth * .8,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Your city',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            TextButton(
                              onPressed: () {
                                print('Detect for me');
                              },
                              child: Text(
                                'Detect for me',
                                style: Theme.of(context).textTheme.bodyMedium!
                                    .copyWith(color: kPrimary),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: 48,
                          width: screenWidth * .8,
                          child: TextFormField(
                            controller: cityEditingController,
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
                            keyboardType: TextInputType.streetAddress,
                            showCursor: false,
                            style: Theme.of(context).textTheme.bodyMedium,
                            textAlign: TextAlign.start,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 56),
                  ElevatedButton(
                    onPressed: state is AuthLoading
                        ? null
                        : () {
                            context.read<AuthBloc>().add(
                              AuthSignupPressed(
                                name: nameEditingController.text.trim(),
                                email: emailEditingController.text.trim(),
                                password: passwordEditingController.text.trim(),
                                city: cityEditingController.text.trim(),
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
                    child: state is AuthLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: kCard,
                            ),
                          )
                        : const Text('Create account'),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text.rich(
                      style: Theme.of(context).textTheme.bodySmall,
                      TextSpan(
                        children: [
                          TextSpan(text: 'Already have an account?  '),
                          TextSpan(
                            text: 'Log in',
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
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
