import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/auth_controller.dart';
import 'package:solarfusion/screens/sign_up_screen.dart';
import 'package:solarfusion/screens/forgot_password_screen.dart';
import 'package:solarfusion/widgets/alt_custom_text_feild.dart';
import 'package:solarfusion/widgets/custom_scaffold.dart';
import 'package:icons_plus/icons_plus.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final authController = Get.find<AuthController>();
  final _formSignInKey = GlobalKey<FormState>();
  var rememberPassword = true.obs;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return CustomScaffold(
      child: Column(
        children: [
          const Expanded(flex: 1, child: SizedBox(height: 10)),
          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 45.0, 25.0, 20.0),
              decoration: BoxDecoration(
                color: colorScheme.surface, // Dynamic background
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40.0),
                  topRight: Radius.circular(40.0),
                ),
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: _formSignInKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Welcome back',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontWeight: FontWeight.w900,
                          color: colorScheme.primary, // Dynamic primary
                        ),
                      ),
                      const SizedBox(height: 40.0),
                      AltCustomTextField(
                        label: 'Email',
                        hintText: 'Enter Registered Email',
                        validator: (value) => value == null || value.isEmpty
                            ? 'Please enter Email'
                            : null,
                        controller: authController.txtEmail,
                      ),
                      const SizedBox(height: 25.0),
                      AltCustomTextField(
                        label: 'Password',
                        hintText: 'Enter Password',
                        obscureText: true,
                        validator: (value) => value == null || value.isEmpty
                            ? 'Please enter Password'
                            : null,
                        controller: authController.txtPass,
                      ),
                      const SizedBox(height: 25.0),
                      Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: rememberPassword.value,
                                  onChanged: (bool? value) {
                                    rememberPassword.value = value!;
                                  },
                                  activeColor: colorScheme.primary,
                                ),
                                Text(
                                  'Remember me',
                                  style: TextStyle(
                                    color: colorScheme.onSurface.withOpacity(0.6),
                                  ),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () => Get.to(() =>  ForgotPasswordScreen()),
                              child: Text(
                                'Forget password?',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formSignInKey.currentState!.validate() &&
                                rememberPassword.value) {
                              authController.signIn();
                            } else if (!rememberPassword.value) {
                              Get.snackbar(
                                'Action Required',
                                'Please agree to the processing of personal data',
                                snackPosition: SnackPosition.BOTTOM,
                              );
                            }
                          },
                          child: const Text('Sign In'),
                        ),
                      ),
                      const SizedBox(height: 20.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Divider(
                              thickness: 0.7,
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              'Continue with',
                              style: TextStyle(
                                color: colorScheme.onSurface.withOpacity(0.6),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 0.7,
                              color: colorScheme.outlineVariant,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () => authController.loginWithGoogle(),
                            child: Logo(Logos.google, size: 35), // Added size
                          ),
                          GestureDetector(
                            onTap: () => authController.loginWithLinkedIn(),
                            child: Logo(Logos.linkedin, size: 35), // Added size
                          ),
                        ],
                      ),
                      const SizedBox(height: 25.0),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: TextStyle(
                              color: colorScheme.onSurface.withOpacity(0.6),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Get.to(() => const SignUpScreen()),
                            child: Text(
                              'Sign up',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: colorScheme.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20.0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}