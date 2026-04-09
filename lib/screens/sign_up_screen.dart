import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:solarfusion/controllers/auth_controller.dart';
import 'package:solarfusion/screens/sign_in_screen.dart';
import 'package:solarfusion/widgets/alt_custom_text_feild.dart';
import 'package:solarfusion/widgets/custom_scaffold.dart';
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final authController = Get.find<AuthController>();

  final _formPage1Key = GlobalKey<FormState>();
  final _formPage2Key = GlobalKey<FormState>();
  final _pageController = PageController();

  void _nextPage() {
    final currentPage = _pageController.page?.round() ?? 0;
    if (currentPage == 0) {
      if (_formPage1Key.currentState?.validate() ?? false) {
        _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
      }
    } else if (currentPage == 1) {
      if (_formPage2Key.currentState?.validate() ?? false) {
        _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
      }
    } else {
      _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);
    }
  }

  void _prevPage() => _pageController.previousPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOut);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      child: Column(
        children: [
          const Expanded(flex: 1, child: SizedBox(height: 10)),
          Expanded(
            flex: 7,
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [_buildPage1(context), _buildPage2(context), _buildPage3(context)],
            ),
          ),
        ],
      ),
    );
  }

  // Helper for page containers to ensure theme consistency
  Widget _pageContainer(BuildContext context, {required Widget child}) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(25.0, 45.0, 25.0, 20.0),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40.0),
          topRight: Radius.circular(40.0),
        ),
      ),
      child: SingleChildScrollView(child: child),
    );
  }

  Widget _buildPage1(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _pageContainer(
      context,
      child: Form(
        key: _formPage1Key,
        child: Column(
          children: [
            Text('Start Your Journey', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.w900, color: colorScheme.primary)),
            const SizedBox(height: 40.0),
            AltCustomTextField(
              controller: authController.nameController,
              label: 'Full Name',
              hintText: 'Enter Full Name',
              validator: (value) => value == null || value.isEmpty ? 'Please enter Full Name' : null,
            ),
            const SizedBox(height: 25.0),
            AltCustomTextField(
              label: 'Username',
              hintText: 'Enter a unique Username',
              controller: authController.userNameController,
              validator: (value) => value == null || value.isEmpty ? 'Please enter a Username' : null,
            ),
            const SizedBox(height: 25.0),
            AltCustomTextField(
              label: 'Mobile No.',
              hintText: '+20 123456789',
              keyboardType: TextInputType.number,
              controller: authController.mobController,
              validator: (value) => value == null || value.isEmpty ? 'Please enter Mobile Number' : null,
            ),
            const SizedBox(height: 15.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Already have an account? ', style: TextStyle(color: colorScheme.onSurface.withOpacity(0.6))),
                GestureDetector(
                  onTap: () => Get.to(() => const SignInScreen()),
                  child: Text('Sign in', style: TextStyle(fontWeight: FontWeight.bold, color: colorScheme.primary)),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _nextPage,
                icon: const Text('Next'),
                label: const Icon(Icons.arrow_forward_rounded),
              ),
            ),
            const SizedBox(height: 25.0),
            _socialDivider(context),
            const SizedBox(height: 25.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(onTap: () => authController.loginWithGoogle(), child: Logo(Logos.google, size: 35)),
                GestureDetector(onTap: () => authController.loginWithLinkedIn(), child: Logo(Logos.linkedin, size: 35)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage2(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _pageContainer(
      context,
      child: Form(
        key: _formPage2Key,
        child: Column(
          children: [
            Text('Almost there...', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.w900, color: colorScheme.primary)),
            const SizedBox(height: 40.0),
            AltCustomTextField(
              label: 'Email',
              hintText: 'Enter Email',
              controller: authController.emailController,
              validator: (value) => value == null || value.isEmpty ? 'Please enter Email' : null,
            ),
            const SizedBox(height: 25.0),
            AltCustomTextField(
              label: 'Password',
              hintText: 'Create a strong Password',
              obscureText: true,
              controller: authController.passController,
              validator: (value) => value == null || value.isEmpty ? 'Please enter Password' : null,
            ),
            const SizedBox(height: 25.0),
            AltCustomTextField(
              label: 'Confirm Password',
              hintText: 'Match the Password',
              obscureText: true,
              controller: authController.confPassController,
              validator: (value) => value == null || value.isEmpty ? 'Please enter Password' : null,
            ),
            const SizedBox(height: 60.0),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _prevPage,
                    icon: const Icon(Icons.arrow_back_rounded),
                    label: const Text('Back'),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _nextPage,
                    icon: const Text('Next'),
                    label: const Icon(Icons.arrow_forward_rounded),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage3(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return _pageContainer(
      context,
      child: Column(
        children: [
          Text('And Finally!', style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.w900, color: colorScheme.primary)),
          const SizedBox(height: 10),
          Text('This helps others recognize you', style: TextStyle(fontSize: 16, color: colorScheme.onSurface.withOpacity(0.6))),
          const SizedBox(height: 60),
          Obx(
            () => GestureDetector(
              onTap: () => _showImagePicker(context),
              child: Stack(
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: colorScheme.primary.withOpacity(0.1),
                      border: Border.all(color: colorScheme.primary, width: 2),
                    ),
                    child: ClipOval(
                      child: authController.profileImage.value != null
                          ? Image.file(File(authController.profileImage.value!.path), fit: BoxFit.cover)
                          : Icon(Icons.person, size: 50, color: colorScheme.tertiary),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(color: colorScheme.primary, shape: BoxShape.circle, border: Border.all(color: colorScheme.surface, width: 2)),
                      child: Icon(Icons.camera_alt, size: 16, color: colorScheme.onPrimary),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          Text('Tap to choose a photo', style: TextStyle(color: colorScheme.primary, fontWeight: FontWeight.w500)),
          const SizedBox(height: 62),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _prevPage,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Back'),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => authController.signUp(),
                  child: const Text('Create Account'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialDivider(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(child: Divider(thickness: 0.7, color: colorScheme.outlineVariant)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text('Or Sign up with', style: TextStyle(color: colorScheme.onSurface.withOpacity(0.6))),
        ),
        Expanded(child: Divider(thickness: 0.7, color: colorScheme.outlineVariant)),
      ],
    );
  }

  void _showImagePicker(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    showModalBottomSheet(
      context: context,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(width: 40, height: 4, margin: const EdgeInsets.only(bottom: 16), decoration: BoxDecoration(color: colorScheme.outlineVariant, borderRadius: BorderRadius.circular(2))),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildOption(context, icon: Icons.camera_alt, label: 'Camera', onTap: () { Get.back(); authController.pickImage(ImageSource.camera); }),
                  _buildOption(context, icon: Icons.photo_library, label: 'Gallery', onTap: () { Get.back(); authController.pickImage(ImageSource.gallery); }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    final colorScheme = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(color: colorScheme.primary.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, size: 30, color: colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}