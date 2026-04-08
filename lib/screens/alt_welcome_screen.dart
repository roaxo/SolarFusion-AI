import 'package:flutter/material.dart';
import 'package:solarfusion/common/theme.dart';
import 'package:solarfusion/screens/alt_sign_in_screen.dart';
import 'package:solarfusion/screens/alt_sign_up_screen.dart';
import 'package:solarfusion/screens/sign_in_screen.dart';
import 'package:solarfusion/widgets/custom_scaffold.dart';
import 'package:solarfusion/widgets/welcome_button.dart';

class AltWelcomeScreen extends StatelessWidget {
  const AltWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          Flexible(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: 0,
                horizontal: 40.0,
              ),
              child: Center(
                child: RichText(
                  textAlign: TextAlign.center,
                  text:  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Get Started!\n',
                        style: TextStyle(
                          fontSize: 45.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      TextSpan(
                        text:
                            '\nEnter personal details to start your solar journey',
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

           Flexible(
            flex: 2,
            child: Align(
              alignment: AlignmentGeometry.bottomRight,
              child: Row(
                children: [
                  Expanded(
                    child: WelcomeButton(
                      buttonText: "Sign in",
                      onTap: AltSignInScreen(),
                      color: Colors.transparent,
                      textColor: Colors.white,
                    ),
                  ),
                  Expanded(
                    child: WelcomeButton(
                      buttonText: 'Sign Up',
                      onTap: AltSignUpScreen(),
                      color: Colors.white,
                      textColor: lightColorScheme.primary ,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
