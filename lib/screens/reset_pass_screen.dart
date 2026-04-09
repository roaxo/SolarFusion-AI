import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/widgets/alt_custom_text_feild.dart';
import '../controllers/auth_controller.dart';

class ResetPassScreen extends StatefulWidget {
  const ResetPassScreen({super.key});

  @override
  State<ResetPassScreen> createState() => _ResetPassScreenState();
}

class _ResetPassScreenState extends State<ResetPassScreen> {
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 25),
                Text(
                  "Reset Password",
                  style: TextStyle(
                    color: colorScheme.onSurface, // Primary text
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  "Type out the New Password",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colorScheme.onSurface.withOpacity(0.7), // Secondary text
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 25),
                AltCustomTextField(
                  controller: authController.txtPass,
                  keyboardType: TextInputType.visiblePassword,
                  hintText: "Password",
                  obscureText: true,
                  label: 'Password',
                  validator: (String? p1) {},
                ),
                const SizedBox(height: 25),
                AltCustomTextField(
                  controller: authController.txtConfPass,
                  keyboardType: TextInputType.visiblePassword,
                  hintText: "Confirm Password",
                  obscureText: true,
                  label: 'Confirm Password',
                  validator: (String? p1) {},
                ),
                const SizedBox(height: 40),
                Obx(
                  () => authController.isLoading.value
                      ? CircularProgressIndicator(color: colorScheme.primary)
                      : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                            onPressed: () => authController.resetPassword(),
                            child: Text("Reset"),
                          ),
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