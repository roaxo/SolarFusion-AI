import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/widgets/alt_custom_text_feild.dart';

import '../controllers/auth_controller.dart';
import '../services/auth_service.dart';
import 'OTP_reset_screen.dart';


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final authController = Get.find<AuthController>();
  final authService = Get.find<AuthService>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Forget Password?",
                style: TextStyle(
                  color: colorScheme.onSurface,
                  fontSize: 30, 
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "Enter Registered Email", // Fixed typo: Regisered -> Registered
                style: TextStyle(
                  color: colorScheme.tertiary,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 80),
              AltCustomTextField(
                hintText: "Email",
                controller: authController.txtEmail,
                keyboardType: TextInputType.emailAddress,
                label: 'Email',
                validator: (value) => value == null || value.isEmpty 
                    ? 'Please enter your email' 
                    : null,
              ),
              const SizedBox(height: 25),

              Obx(
                () => authController.isLoading.value
                    ? CircularProgressIndicator(color: colorScheme.primary)
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () async {
                            // Call the service
                            await authController.sendEmailOTP();
                            Get.to(() =>  OtpResetScreen());
                          },
                          child: const Text("Next"),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
