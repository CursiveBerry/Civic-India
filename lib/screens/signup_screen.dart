import 'package:civic_indian/widgets/app_color.dart';
import 'package:flutter/material.dart';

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
                  "Join your city",
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                Text(
                  "Report issues, back your neighbours, get fixes done ...",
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

                // Name Slot
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Full name',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                    ),
                    SizedBox(
                      height: 48,
                      width: screenWidth * .8,
                      child: TextFormField(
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
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),

                //Email slot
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
                        style: Theme.of(
                          context,
                        ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                        textAlign: TextAlign.start,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),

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
                            style: Theme.of(
                              context,
                            ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                          ),
                          TextButton(
                            onPressed: () {
                              print('Detect for me');
                            },
                            child: Text(
                              'Detect for me',
                              style: Theme.of(context).textTheme.bodyMedium!
                                  .copyWith(fontSize: 16, color: kPrimary),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 48,
                        width: screenWidth * .8,
                        child: TextFormField(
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
                          ),
                          keyboardType: TextInputType.streetAddress,
                          showCursor: false,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium!.copyWith(fontSize: 16),
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 32),
                ElevatedButton(
                  onPressed: () {
                    print('Create account');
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
                  child: Text('Create account'),
                ),
                Spacer(),
                TextButton(
                  onPressed: () {
                    print('Login account');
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
