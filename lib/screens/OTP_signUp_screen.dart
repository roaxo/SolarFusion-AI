import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';
import 'package:solarfusion/common/theme.dart';

import '../controllers/auth_controller.dart';

class OtpSignupScreen extends StatelessWidget {
  OtpSignupScreen({super.key});

  final authController = Get.find<AuthController>();
  final _otpPinFieldController = GlobalKey<OtpPinFieldState>();

  @override
  Widget build(BuildContext context) {
    final String email = authController.txtEmail.text.trim();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 25),
            child: Column(
              children: [
                const SizedBox(height: 64),
                Text(
                  "Verification",
                  style: TextStyle(
                    color: colorScheme.onSurface,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "We have sent an OTP to your email",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colorScheme.tertiary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  email,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 60),

                OtpPinField(
                  key: _otpPinFieldController,
                  autoFillEnable: true,
                  textInputAction: TextInputAction.done,
                  onSubmit: (newCode) {
                    authController.otpCode.value = newCode;
                    authController.verifySignUpOTP();
                  },
                  onChange: (newCode) {
                    authController.otpCode.value = newCode;
                  },
                  fieldWidth: 42,
                  fieldHeight: 55,
                  otpPinFieldStyle: OtpPinFieldStyle(
                    textStyle: TextStyle(
                      fontSize: 22.0,
                      color: colorScheme.onSurface, // Dynamic text color
                    ),
                    defaultFieldBorderColor: Colors.transparent,
                    activeFieldBorderColor: colorScheme.primary,
                    // Using secondary with opacity for a modern look
                    defaultFieldBackgroundColor: colorScheme.secondary.withOpacity(0.1),
                    activeFieldBackgroundColor: colorScheme.surface,
                  ),
                  maxLength: 6,
                  showCursor: true,
                  cursorColor: colorScheme.primary,
                  mainAxisAlignment: MainAxisAlignment.center,
                  otpPinFieldDecoration: OtpPinFieldDecoration.defaultPinBoxDecoration,
                ),

                const SizedBox(height: 60),

                GestureDetector(
                  onTap: () {
                    authController.resendOTP();
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Didn't Receive? ",
                        style: TextStyle(
                          color: colorScheme.tertiary,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        "Click Here",
                        style: TextStyle(
                          color: colorScheme.primary,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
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