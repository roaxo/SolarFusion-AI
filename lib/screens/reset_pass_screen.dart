import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../common/Tcolor.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/round_button.dart';

class ResetPassScreen extends StatefulWidget {
  const ResetPassScreen({super.key});

  @override
  State<ResetPassScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<ResetPassScreen> {
  final authController = Get.find<AuthController>();
  @override
  // void dispose() {
  //   super.dispose();
  //   authController.txtConfPass.dispose();
  //   authController.txtPassreset.dispose();
  // }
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
                SizedBox(height: 25),
                Text(
                  "Reset Password",
                  style: TextStyle(
                    color: TColor.primaryText,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Type out the New Password",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: TColor.secondaryText,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 25),

                CustomTextfield(
                  controller: authController.txtPass,
                  keyboardType: TextInputType.visiblePassword,
                  hintText: "Password",
                  obscureText: true,
                ),

                const SizedBox(height: 25),
                CustomTextfield(
                  controller: authController.txtConfPass,
                  keyboardType: TextInputType.visiblePassword,
                  hintText: "Confirm Password",
                  obscureText: true,
                ),

                const SizedBox(height: 25),

                Obx(
                  () => authController.isLoading.value
                      ? const CircularProgressIndicator()
                      : RoundButton(
                          onTap: () => authController.resetPassword(),
                          title: "Reset",
                        ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
