import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/controllers/request_controller.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user_model.dart';
import '../screens/OTP_reset_screen.dart';
import '../screens/OTP_signUp_screen.dart';
import '../screens/reset_pass_screen.dart';
import '../screens/sign_in_screen.dart';
import '../common/main_tab.dart';
import '../screens/home_screen.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  final txtEmail = TextEditingController();
  final txtPass = TextEditingController();
  final txtConfPass = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confPassController = TextEditingController();
  final nameController = TextEditingController();
  final userNameController = TextEditingController();
  final mobController = TextEditingController();
  final addressController = TextEditingController();

  var isLoading = false.obs;
  var otpCode = ''.obs;
  var token = ''.obs;
  var currentUser = Rxn<UserModel>();
  var currentUserId = 0.obs;
  var profileImage = Rxn<XFile>();

  @override
  void onInit() {
    super.onInit();
    ever(currentUser, (_) => _syncProfileFields());
    _syncProfileFields();
  }

  @override
  void onClose() {
    txtEmail.dispose();
    txtPass.dispose();
    txtConfPass.dispose();
    emailController.dispose();
    passController.dispose();
    confPassController.dispose();
    nameController.dispose();
    userNameController.dispose();
    mobController.dispose();
    addressController.dispose();
    super.onClose();
  }

  void _syncProfileFields() {
    final user = currentUser.value;
    if (user == null) return;
    userNameController.text = user.userName;
    emailController.text = user.email;
    mobController.text = user.phoneNumber ?? '';
    addressController.text = user.address ?? '';
  }

  Future<void> signIn() async {
    final email = txtEmail.text.trim();
    final pass = txtPass.text.trim();
    if (email.isEmpty || pass.isEmpty) return;

    isLoading.value = true;
    try {
      final resp = await _authService.signIn(email, pass);
      if (resp.statusCode == 200) {
        token.value = resp.data['data'];
        currentUserId.value = resp.data['meta']['id'];
        await fetchUserDetail(currentUserId.value);
        Get.offAll(() => MainTabScreen());
      }
    } catch (e) {
      Get.snackbar('Login Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    try {
      final resp = await _authService.signOut();
      if (resp.statusCode == 200) Get.offAll(SignInScreen());
    } catch (e) {
      Get.snackbar('Sign Out Error', e.toString());
    }
  }

  Future<void> signUp() async {
    final name = nameController.text.trim();
    final userName = userNameController.text.trim();
    final email = emailController.text.trim();
    final phone = mobController.text.trim();
    final pass = passController.text.trim();
    final confPass = confPassController.text.trim();

    if ([name, userName, email, phone, pass].any((f) => f.isEmpty)) {
      Get.snackbar('Error', 'Please fill in all required fields');
      return;
    }
    if (pass != confPass) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    isLoading.value = true;
    try {
      final resp = await _authService.signUp(
        name: name,
        userName: userName,
        email: email,
        phoneNumber: phone,
        password: pass,
        confirmPassword: confPass,
        imagePath: profileImage.value?.path,
      );
      if (resp.statusCode == 200) {
        Get.snackbar('Success', 'Account created successfully!');
        Get.offAll(() => OtpSignupScreen());
      }
    } catch (e) {
      Get.snackbar('Sign Up Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendEmailOTP() async {
    final email = txtEmail.text.trim();
    if (email.isEmpty) return;

    isLoading.value = true;
    try {
      final resp = await _authService.resetPasswordRequest(email);
      if (resp.statusCode == 200) {
        Get.snackbar('OTP', 'OTP sent successfully');
        Get.to(() => OtpResetScreen());
      }
    } catch (e) {
      Get.snackbar('OTP Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void resendOTP() => sendEmailOTP();

  Future<void> verifyResetOTP() async {
    if (otpCode.value.length < 6) {
      Get.snackbar('Error', 'Please enter the full 6-digit code');
      return;
    }
    isLoading.value = true;
    try {
      final resp = await _authService.sendResetOTP(
        txtEmail.text.trim(),
        otpCode.value,
      );
      if (resp.statusCode == 200) {
        Get.snackbar('Success', 'OTP verified!');
        Get.off(() => ResetPassScreen());
      } else if (resp.statusCode == 404) {
        Get.snackbar('OTP', 'Please enter the correct OTP');
      }
    } catch (e) {
      Get.snackbar('Verification Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifySignUpOTP() async {
    if (otpCode.value.length < 6) {
      Get.snackbar('Error', 'Please enter the full 6-digit code');
      return;
    }
    isLoading.value = true;
    try {
      final resp = await _authService.sendSignUpOTP(
        emailController.text.trim(),
        otpCode.value,
      );
      if (resp.statusCode == 200) Get.off(() => HomeScreen());
    } catch (e) {
      Get.snackbar('Verification Failed', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ── Password ───────────────────────────────────────────────────
  Future<void> resetPassword() async {
    final pass = txtPass.text.trim();
    final confPass = txtConfPass.text.trim();

    if (pass.isEmpty || confPass.isEmpty) {
      Get.snackbar('Error', 'Please fill in all fields');
      return;
    }
    if (pass != confPass) {
      Get.snackbar('Error', 'Passwords do not match');
      return;
    }

    isLoading.value = true;
    try {
      final resp = await _authService.resetPassword(
        email: txtEmail.text.trim(),
        password: pass,
        confirmPassword: confPass,
      );
      if (resp.statusCode == 200) {
        Get.snackbar('Password', 'Reset successful');
        txtPass.clear();
        txtConfPass.clear();

        Get.find<RequestController>().fetchRequests();
        Get.find<PanelController>().fetchPanels();
        Get.offAll(() => const SignInScreen());
      }
    } catch (e) {
      Get.snackbar('Reset Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ── Profile ────────────────────────────────────────────────────
  Future<void> fetchUserDetail(int id) async {
    isLoading.value = true;
    try {
      final resp = await _authService.getUserById(id);
      if (resp.statusCode == 200) {
        currentUser.value = UserModel.fromJson(resp.data['data']);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    if (currentUser.value == null) return;

    isLoading.value = true;
    try {
      final resp = await _authService.updateUser(
        data: {
          'Id': currentUser.value!.id,
          'UserName': userNameController.text.trim(),
          'Email': emailController.text.trim(),
          'PhoneNumber': mobController.text.trim(),
          'Address': addressController.text.trim(),
          'RoleId': 3,
        },
        imagePath: profileImage.value?.path,
      );
      if (resp.statusCode == 200) {
        currentUser.value = UserModel.fromJson(resp.data['data']);
        profileImage.value = null;
        _syncProfileFields();
        Get.snackbar('Success', 'Profile updated successfully');
      }
    } catch (e) {
      Get.snackbar('Update Error', e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final image = await ImagePicker().pickImage(
        source: source,
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 80,
      );
      if (image != null) profileImage.value = image;
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image');
    }
  }

  // ── Social login ───────────────────────────────────────────────
  Future<void> loginWithLinkedIn() async {
    if (!await launchUrl(
      _authService.linkedInUrl,
      mode: LaunchMode.externalApplication,
    )) {
      Get.snackbar('Error', 'Could not launch LinkedIn login');
    }
  }

  Future<void> loginWithGoogle() async {
    if (!await launchUrl(
      _authService.googleUrl,
      mode: LaunchMode.externalApplication,
    )) {
      Get.snackbar('Error', 'Could not launch Google login');
    }
  }
}
