import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';

import '../common/Tcolor.dart';
import '../controllers/auth_controller.dart';

class OtpSignupScreen extends StatelessWidget {
  OtpSignupScreen({super.key});

  final authController = Get.find<AuthController>();
  final _otpPinFieldController = GlobalKey<OtpPinFieldState>();

  @override
  Widget build(BuildContext context) {
    final String email = authController.txtEmail.text.trim();

    return Scaffold(
      backgroundColor: const Color(0xffffffff),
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
                    color: TColor.primaryText,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "We have sent an OTP to your email",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: TColor.secondaryText,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  email,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: TColor.primary,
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
                    textStyle: const TextStyle(
                      fontSize: 22.0,
                      color: Colors.black,
                    ),
                    defaultFieldBorderColor: Colors.transparent,
                    activeFieldBorderColor: TColor.primary,
                    defaultFieldBackgroundColor: TColor.textfield,
                    activeFieldBackgroundColor: TColor.textfield,
                  ),

                  maxLength: 6,
                  showCursor: true,
                  cursorColor: TColor.primary,
                  mainAxisAlignment: MainAxisAlignment.center,
                  otpPinFieldDecoration:
                      OtpPinFieldDecoration.defaultPinBoxDecoration,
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
                          color: TColor.secondaryText,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "Click Here",
                        style: TextStyle(
                          color: TColor.primary,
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
