import 'package:flutter/material.dart';
import 'dart:io';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../common/Tcolor.dart';
import '../controllers/auth_controller.dart';

class ProfileScreen extends GetView<AuthController> {
  const ProfileScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColor.uiSecondary,
      body: SafeArea(
        child: Obx(() {
          final user = controller.currentUser.value;
          const String baseUrl = "https://renewenergy.runasp.net";

          if (user == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // Profile Image
                Center(
                  child: Stack(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: TColor.primary, width: 2),
                        ),
                        child: CircleAvatar(
                          radius: 55,
                          backgroundColor: TColor.uiVariant,
                          backgroundImage: controller.profileImage.value != null
                              ? FileImage(
                                  File(controller.profileImage.value!.path),
                                )
                              : (user.profileImage != null
                                    ? NetworkImage(
                                        "$baseUrl${user.profileImage}",
                                      )
                                    : null),
                          child:
                              controller.profileImage.value == null &&
                                  user.profileImage == null
                              ? Icon(
                                  Icons.person,
                                  size: 50,
                                  color: TColor.placeholder,
                                )
                              : null,
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () => _showImagePicker(context),
                          child: CircleAvatar(
                            backgroundColor: TColor.primary,
                            radius: 18,
                            child: Icon(
                              Icons.camera_alt,
                              size: 18,
                              color: TColor.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 15),

                // User Name & Role
                Text(
                  user.userName,
                  style: TextStyle(
                    color: TColor.textDark,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: TColor.primary.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    user.role.toUpperCase(),
                    style: TextStyle(
                      color: TColor.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Input Fields
                _buildComparisonInput(
                  label: "Username",
                  currentValue: user.userName,
                  controller: controller.userNameController,
                  icon: Icons.person_outline,
                ),
                _buildComparisonInput(
                  label: "Email",
                  currentValue: user.email,
                  controller: controller.emailController,
                  icon: Icons.email_outlined,
                ),
                _buildComparisonInput(
                  label: "Phone",
                  currentValue: user.phoneNumber ?? "Not Set",
                  controller: controller.mobController,
                  icon: Icons.phone_android_outlined,
                ),
                _buildComparisonInput(
                  label: "Address",
                  currentValue: user.address ?? "Not Set",
                  controller: controller.addressController,
                  icon: Icons.location_on_outlined,
                ),

                const SizedBox(height: 30),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TColor.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.updateProfile(),
                    child: controller.isLoading.value
                        ? CircularProgressIndicator(color: TColor.white)
                        : Text(
                            "SAVE CHANGES",
                            style: TextStyle(
                              color: TColor.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildComparisonInput({
    required String label,
    required String currentValue,
    required TextEditingController controller,
    required IconData icon,
  }) {
    final isChanged =
        controller.text.isNotEmpty && controller.text != currentValue;
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: TColor.uiPrimary,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: TColor.uiVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isChanged) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Changed',
                style: TextStyle(
                  color: Colors.green[800],
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
          ],
          TextField(
            controller: controller,
            style: TextStyle(
              color: TColor.text,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              isDense: true,
              labelText: label,
              labelStyle: TextStyle(color: TColor.primary, fontSize: 14),
              prefixIcon: Icon(icon, color: TColor.primary),
              border: InputBorder.none,
              hintText: "Edit $label...",
              hintStyle: TextStyle(color: TColor.placeholder, fontSize: 14),
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ],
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
              color: TColor.primary.withValues(alpha: 0.1),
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
                      Get.back();
                      controller.pickImage(ImageSource.camera);
                    },
                  ),
                  _buildOption(
                    icon: Icons.photo_library,
                    label: 'Gallery',
                    onTap: () {
                      Get.back();
                      controller.pickImage(ImageSource.gallery);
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
