import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../common/Tcolor.dart';
import '../controllers/auth_controller.dart';
import '../services/auth_service.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/round_button.dart';
import 'OTP_reset_screen.dart';

// ignore: must_be_immutable
class ForgotPasswordScreen extends StatefulWidget {
  ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final isLoading = false.obs;
  final authController = Get.find<AuthController>();
  final authService = Get.find<AuthService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Forget Password?",
                style: TextStyle(
                  color: TColor.primaryText,
                  fontSize: 30,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                "Enter Regisered Email",
                style: TextStyle(
                  color: TColor.secondaryText,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 80),
              CustomTextfield(
                hintText: "email",
                controller: authController.txtEmail,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 25),

              Obx(
                () => authController.isLoading.value
                    ? const CircularProgressIndicator()
                    : RoundButton(
                        title: "Next",
                        onTap: () {
                          authController.sendEmailOTP();
                          Get.to(() => OtpResetScreen());
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
