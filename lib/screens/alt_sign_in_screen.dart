import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/common/theme.dart';
import 'package:solarfusion/controllers/auth_controller.dart';
import 'package:solarfusion/screens/alt_sign_up_screen.dart';
import 'package:solarfusion/screens/forgot_password_screen.dart';
import 'package:solarfusion/widgets/alt_custom_text_feild.dart';
import 'package:solarfusion/widgets/custom_scaffold.dart';
import 'package:icons_plus/icons_plus.dart';

class AltSignInScreen extends StatefulWidget {
  const AltSignInScreen({super.key});

  @override
  State<AltSignInScreen> createState() => _AltSignInScreenState();
}

class _AltSignInScreenState extends State<AltSignInScreen> {
  final authController = Get.find<AuthController>();

  final _formSignInKey = GlobalKey<FormState>();
  var rememberPassword = true.obs;

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          Expanded(flex: 1, child: SizedBox(height: 10)),
          Expanded(
            flex: 7,
            child: Container(
              padding: const EdgeInsets.fromLTRB(25.0, 45.0, 25.0, 20.0),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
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
                          color: lightColorScheme.primary,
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
                                  activeColor: lightColorScheme.primary,
                                ),
                                const Text(
                                  'Remember me',
                                  style: TextStyle(color: Colors.black45),
                                ),
                              ],
                            ),
                            GestureDetector(
                              onTap: () {
                                Get.to(() => ForgotPasswordScreen());
                              },
                              child: Text(
                                'Forget password?',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: lightColorScheme.primary,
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
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Processing Data'),
                                ),
                              );
                            } else if (!rememberPassword.value) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please agree to the processing of personal data',
                                  ),
                                ),
                              );
                            }

                            authController.signIn();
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
                              color: Colors.grey.withOpacity(0.5),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: 0,
                              horizontal: 10,
                            ),
                            child: Text(
                              'Continue with',
                              style: TextStyle(color: Colors.black45),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              thickness: 0.7,
                              color: Colors.grey.withOpacity(0.5),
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
                            child: Logo(Logos.google),
                          ),
                          GestureDetector(
                            onTap: () => authController.loginWithLinkedIn(),
                            child: Logo(Logos.linkedin),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25.0),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Don\'t have an account? ',
                            style: TextStyle(color: Colors.black45),
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.to(() => AltSignUpScreen());
                            },
                            child: Text(
                              'Sign up',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: lightColorScheme.primary,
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
