import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/Tcolor.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/round_button.dart';
import '../widgets/round_icon_button.dart';
import 'forgot_password_screen.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final authController = Get.find<AuthController>();
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // SizedBox(height: 15),
                Text(
                  "Hey There!",
                  style: TextStyle(
                    color: TColor.primaryText,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Enter your Data to start your Solar Energy Journey ",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: TColor.secondaryText,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 25),

                CustomTextfield(
                  controller: authController.txtEmail,
                  keyboardType: TextInputType.emailAddress,
                  hintText: "Email",
                ),

                const SizedBox(height: 25),
                CustomTextfield(
                  controller: authController.txtPass,
                  keyboardType: TextInputType.visiblePassword,
                  hintText: "Password",
                  obscureText: true,
                ),

                const SizedBox(height: 25),

                RoundButton(
                  onTap: () {
                    authController.verifySignIn();
                  },
                  title: "Sign In",
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    Get.to(() => ForgotPasswordScreen());
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: TColor.placeholder,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const SizedBox(height: 20),
                Text(
                  "Or Sign Up Using",
                  style: TextStyle(
                    color: TColor.placeholder,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 20),

                RoundIconButton(
                  title: "Continue With Google",
                  color: const Color(0xffDD4B39),
                  icon: "assets/images/google_logo.png",
                  onTap: () => authController.loginWithGoogle(),
                ),
                const SizedBox(height: 25),

                RoundIconButton(
                  title: "Continue with LinkedIn",
                  color: const Color(0xff367FC0),
                  icon: "assets/images/LinkedIn_icon.svg.png",
                  onTap: () => authController.loginWithLinkedIn(),
                ),

                const SizedBox(height: 40),

                TextButton(
                  onPressed: () {
                    Get.to(() => SignUpScreen());
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Don't Have an Account?",
                        style: TextStyle(
                          color: TColor.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        " Sign Up",
                        style: TextStyle(
                          color: TColor.secondaryText,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
