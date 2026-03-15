import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../common/Tcolor.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/round_button.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatelessWidget {
  SignUpScreen({super.key});

  final authController = Get.find<AuthController>();


  //roaakhelghandour@gmail.com
  // roaxo_
  //12Rz#$567

  void _showImagePicker(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Choose Profile Photo',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: TColor.primaryText,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildOption(
                    icon: Icons.camera_alt,
                    label: 'Camera',
                    onTap: () {
                      Get.back(); // ✅ Use GetX navigation
                      authController.pickImage(ImageSource.camera);
                    },
                  ),
                  _buildOption(
                    icon: Icons.photo_library,
                    label: 'Gallery',
                    onTap: () {
                      Get.back(); // ✅ Use GetX navigation
                      authController.pickImage(ImageSource.gallery);
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: TColor.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 30, color: TColor.primary),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: TColor.primaryText,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffffff),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Sign Up",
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

                // Profile Image Picker
                Obx(
                  () => GestureDetector(
                    onTap: () => _showImagePicker(context),
                    child: Stack(
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: TColor.placeholder.withOpacity(0.3),
                            border: Border.all(color: TColor.primary, width: 2),
                          ),
                          child: ClipOval(
                            child: authController.profileImage.value != null
                                ? Image.file(
                                    File(
                                      authController.profileImage.value!.path,
                                    ),
                                    fit: BoxFit.cover,
                                    width: 100,
                                    height: 100,
                                  )
                                : Icon(
                                    Icons.person,
                                    size: 50,
                                    color: TColor.placeholder,
                                  ),
                          ),
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: TColor.primary,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                CustomTextfield(
                  controller: authController.nameController,
                  hintText: "Full name",
                ),

                const SizedBox(height: 25),
                CustomTextfield(
                  controller: authController.userNameController,
                  hintText: "Username",
                ),
                const SizedBox(height: 25),

                CustomTextfield(
                  hintText: "Email",
                  controller: authController.emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 25),
                CustomTextfield(
                  hintText: "Mobile No.",
                  controller: authController.mobController,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 25),
                CustomTextfield(
                  hintText: "Create a Strong Password",
                  controller: authController.passController,
                  obscureText: true,
                ),
                const SizedBox(height: 25),
                CustomTextfield(
                  hintText: "Confirm Password",
                  controller: authController.confPassController,
                  obscureText: true,
                ),

                const SizedBox(height: 25),

                Obx(
                  () => authController.isLoading.value
                      ? const CircularProgressIndicator()
                      : RoundButton(
                          onTap: () => authController.signUp(),
                          title: "Create Account",
                        ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {
                    Get.to(() => SignInScreen());
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "Already have an account? ",

                        style: TextStyle(
                          color: TColor.secondaryText,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        "Sign In",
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
