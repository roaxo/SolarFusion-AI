import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:image_picker/image_picker.dart';
import 'package:solarfusion/common/theme.dart';
import 'package:solarfusion/controllers/auth_controller.dart';
import 'package:solarfusion/screens/alt_sign_in_screen.dart';
import 'package:solarfusion/widgets/alt_custom_text_feild.dart';
import 'package:solarfusion/widgets/custom_scaffold.dart';

class AltSignUpScreen extends StatefulWidget {
  const AltSignUpScreen({super.key});

  @override
  State<AltSignUpScreen> createState() => _AltSignUpScreenState();
}

class _AltSignUpScreenState extends State<AltSignUpScreen> {
  final authController = Get.find<AuthController>();

  final _formPage1Key = GlobalKey<FormState>();
  final _formPage2Key = GlobalKey<FormState>();
  final _pageController = PageController();
  bool rememberPassword = true;

  void _nextPage() {
  final currentPage = _pageController.page?.round() ?? 0;

  if (currentPage == 0) {
    if (_formPage1Key.currentState?.validate() ?? false) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  } else if (currentPage == 1) {
    if (_formPage2Key.currentState?.validate() ?? false) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  } else {
    // page 3 has no form, just navigate
    _pageController.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }
}
  void _prevPage() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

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
          Expanded(flex: 1, child: SizedBox(height: 10)),
          Expanded(
            flex: 7,
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [_buildPage1(), _buildPage2(), _buildPage3()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage1() {
    return Container(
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
          key: _formPage1Key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Start Your Journey',
                style: TextStyle(
                  fontSize: 30.0,
                  fontWeight: FontWeight.w900,
                  color: lightColorScheme.primary,
                ),
              ),
              const SizedBox(height: 40.0),
              AltCustomTextField(
                controller: authController.nameController,

                label: 'Full Name',
                hintText: 'Enter Full Name',
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter Full Name'
                    : null,
              ),
              const SizedBox(height: 25.0),
              AltCustomTextField(
                label: 'Username',
                hintText: 'Enter a unique Username',
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter a UserName'
                    : null,
                controller: authController.userNameController,
              ),
              const SizedBox(height: 25.0),
              AltCustomTextField(
                label: 'Mobile No.',
                hintText: '+20 123456789',
                keyboardType: TextInputType.number,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter Mobile Number'
                    : null,
                controller: authController.mobController,
              ),

              const SizedBox(height: 20.0),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account? ',
                    style: TextStyle(color: Colors.black45),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.to(() => AltSignInScreen());
                    },
                    child: Text(
                      'Sign in',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: lightColorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25.0),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Text('Next'),
                  label: const Icon(Icons.arrow_forward_rounded),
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
                    padding: EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                    child: Text(
                      'Or Sign up with',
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
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage2() {
    return Container(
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
          key: _formPage2Key,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Almost there...',
                style: TextStyle(
                  fontSize: 30.0,
                  fontWeight: FontWeight.w900,
                  color: lightColorScheme.primary,
                ),
              ),
              const SizedBox(height: 40.0),

              AltCustomTextField(
                label: 'Email',
                hintText: 'Enter Email',
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter Email'
                    : null,
                controller: authController.emailController,
              ),

              const SizedBox(height: 25.0),

              AltCustomTextField(
                label: 'Password',
                hintText: 'Create a strong Password',
                obscureText: true,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter Password'
                    : null,
                controller: authController.passController,
              ),
              const SizedBox(height: 25.0),
              AltCustomTextField(
                label: 'Confirm Password',
                hintText: 'Match thefl Password',
                obscureText: true,
                validator: (value) => value == null || value.isEmpty
                    ? 'Please enter Password'
                    : null,
                controller: authController.confPassController,
              ),
              const SizedBox(height: 60.0),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _prevPage,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: lightColorScheme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: lightColorScheme.primary),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Back'),
                    ),
                  ),
                  const SizedBox(width: 15),

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: const Text('Next'),
                      label: const Icon(Icons.arrow_forward_rounded),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPage3() {
    return Container(
      padding: const EdgeInsets.fromLTRB(25.0, 45.0, 25.0, 20.0),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40.0),
          topRight: Radius.circular(40.0),
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          children: [
            Text(
              'and FInally!',
              style: TextStyle(
                fontSize: 30.0,
                fontWeight: FontWeight.w900,
                color: lightColorScheme.primary,
              ),
            ),
        
            const SizedBox(height: 10),
            const Text(
              'This helps others recognize you',
              style: TextStyle(
                fontSize: 16,
                color: Colors.black45),
              
            ),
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
                        color: lightColorScheme.secondary.withOpacity(0.3),
                        border: Border.all(
                          color: lightColorScheme.primary,
                          width: 2,
                        ),
                      ),
                      child: ClipOval(
                        child: authController.profileImage.value != null
                            ? Image.file(
                                File(authController.profileImage.value!.path),
                                fit: BoxFit.cover,
                                width: 100,
                                height: 100,
                              )
                            : Icon(
                                Icons.person,
                                size: 50,
                                color: lightColorScheme.surface,
                              ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: lightColorScheme.primary,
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
        
            const SizedBox(height: 15),
          Text(
            'Tap to choose a photo',
            style: TextStyle(
              color: lightColorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        
          const SizedBox(height: 62,),
        
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _prevPage,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: lightColorScheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: BorderSide(color: lightColorScheme.primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text('Back'),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => authController.signUp(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: lightColorScheme.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('Create Account'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ],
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
            color: lightColorScheme.primary.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 30,
            color: lightColorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: lightColorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    ),
  );
}

void _showImagePicker(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: lightColorScheme.background,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // drag handle
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: lightColorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
           
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: () {
                    Get.back();
                    authController.pickImage(ImageSource.camera);
                  },
                ),
                _buildOption(
                  icon: Icons.photo_library,
                  label: 'Gallery',
                  onTap: () {
                    Get.back();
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
}
