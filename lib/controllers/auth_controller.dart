import 'package:flutter/widgets.dart';
import 'package:solarfusion/common/main_tab.dart';
import 'package:solarfusion/screens/OTP_signUp_screen.dart';
import 'package:solarfusion/screens/reset_pass_screen.dart';
import 'package:solarfusion/screens/sign_in_screen.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user_model.dart';
import '../screens/OTP_reset_screen.dart';
import '../screens/home_screen.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final authService = Get.find<AuthService>();

  final txtEmail = TextEditingController();
  final txtPass = TextEditingController();
  final txtPassreset = TextEditingController();
  final txtConfPass = TextEditingController();
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final confPassController = TextEditingController();
  final nameController = TextEditingController();
  final userNameController = TextEditingController();
  final mobController = TextEditingController();
  final addressController = TextEditingController();
  final numOfHighDevicesController = TextEditingController();
  final numOfHomeResidentController = TextEditingController();
  final roofAreaController = TextEditingController();
  final placeAreaController = TextEditingController();

  var isLoading = false.obs;
  var otpCode = "".obs;
  var pickedImagePath = "".obs;
  var profileImage = Rxn<XFile>();
  var token = "".obs;
  var currentUser = Rxn<UserModel>();
  var currentUserId = 0.obs;

  @override
  void onInit() {
    super.onInit();
    userNameController.addListener(() => update());
    emailController.addListener(() => update());
    mobController.addListener(() => update());
    addressController.addListener(() => update());
    ever(currentUser, (_) => refreshEditorFields());
    refreshEditorFields();
  }

  void refreshEditorFields() {
    if (currentUser.value != null) {
      final user = currentUser.value!;
      userNameController.text = user.userName;
      emailController.text = user.email;
      mobController.text = user.phoneNumber ?? "";
      addressController.text = user.address ?? "";
    }
  }

  Future<void> loginWithLinkedIn() async {
    //this stays in controolere cause it's a UI lvl change,
    if (!await launchUrl(
      authService.linkedInUrl,
      mode: LaunchMode.externalApplication,
    )) {
      Get.snackbar("Error", "Could not launch LinkedIn login");
    }
  }

  Future<void> loginWithGoogle() async {
    if (!await launchUrl(
      authService.googleUrl,
      mode: LaunchMode.externalApplication,
    )) {
      Get.snackbar("Error", "Could not launch Google logi n");
    }
  }

  Future<void> sendEmailOTP() async {
    final email = txtEmail.text.trim();
    if (email.isEmpty) return;
    isLoading.value = true;

    try {
      final resp = await authService.resetPasswordRequest(email);
      if (resp.statusCode == 200) {
        Get.snackbar("OTP", "OTP Sent Successfully");
        Get.to(() => OtpResetScreen());
      }
    } catch (e) {
      print(e);
      Get.snackbar("OTP", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void resendOTP() {
    sendEmailOTP();
  }

  Future<void> verifyResetOTP() async {
    final email = txtEmail.text.trim();
    final code = otpCode.value;

    if (code.length < 6) {
      Get.snackbar("Error", "Please enter the full 6-digit code");
      return;
    }

    isLoading.value = true;
    try {
      final resp = await authService.sendResetOTP(email, code);

      if (resp.statusCode == 200) {
        Get.snackbar("Success", "OTP Verified!");
        Get.off(() => ResetPassScreen());
      } else if (resp.statusCode == 404) {
        Get.snackbar("OTP", "please enter the correct OTP");
      }
    } catch (e) {
      Get.snackbar("Verification Failed", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifySignUpOTP() async {
    final email = emailController.text.trim();
    final code = otpCode.value;

    if (code.length < 6) {
      Get.snackbar("Error", "Please enter the full 6-digit code");
      return;
    }

    isLoading.value = true;
    try {
      final resp = await authService.sendSignUpOTP(email, code);
      // 👆 If the line above crashes (Parsing error), the lines below NEVER RUN.
      if (resp.statusCode == 200) {
        Get.off(() => HomeScreen());
      }
    } catch (e) {
      Get.snackbar("Verification Failed", e.toString());
    }
  }

  Future<void> verifySignIn() async {
    final email = txtEmail.text.trim();
    final pass = txtPass.text.trim();
    if (email.isEmpty || pass.isEmpty) return;
    isLoading.value = true;

    try {
      final resp = await authService.verifySignIn(email, pass);
      if (resp.statusCode == 200) {
        token.value = resp.data['data'];
        currentUserId.value = resp.data['meta']['id'];

        //to ensure that the info i available once logged in
        await fetchUserDetail(currentUserId.value);
        // Get.snackbar("LOGIN", "Login successful");
        Get.offAll(() => MainTabScreen());
      } else if (resp.statusCode == 500) {
        print("server error");
        return;
      }
    } catch (e) {
      print(e);
      Get.snackbar("LOGIN", e.toString());
      return;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> verifySignout() async {
    try {
      final resp = await authService.verifySignout();
      if (resp.statusCode == 200) {
        Get.offAll(SignInScreen());
      }
    } catch (e) {
      Get.snackbar("sign out Error", e.toString());
    }
  }

  Future<void> resetPassword() async {
    final email = txtEmail.text.trim();
    final pass = txtPass.text.trim();
    final passConf = txtConfPass.text.trim();

    if (passConf.isEmpty || pass.isEmpty) {
      Get.snackbar("Error", "Please fill in all fields");
      return;
    }

    if (pass != passConf) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isLoading.value = true;
    try {
      final resp = await authService.resetPassword(email, pass, passConf);
      if (resp.statusCode == 200) {
        Get.snackbar("PAssword", "Reset is successful");
        txtPassreset.clear();
        txtConfPass.clear();

        Get.offAll(() => const SignInScreen());
      }
    } catch (e) {
      print(e);
      Get.snackbar("LOGIN", e.toString());
      return;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signUp() async {
    final name = nameController.text.trim();
    final userName = userNameController.text.trim();
    final email = emailController.text.trim();
    final phoneNumber = mobController.text.trim();
    final password = passController.text.trim();
    final confPass = confPassController.text.trim();

    // Validate required fields
    if (name.isEmpty ||
        userName.isEmpty ||
        email.isEmpty ||
        phoneNumber.isEmpty ||
        password.isEmpty) {
      Get.snackbar("Error", "Please fill in all required fields");
      return;
    }

    if (password != confPass) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isLoading.value = true;
    try {
      final resp = await authService.verifySignUp(
        name,
        userName,
        email,
        phoneNumber,
        password,
        confPass,
        pickedImagePath.value,
      );
      if (resp.statusCode == 200) {
        Get.snackbar("Success", "Account created successfully!");
        Get.offAll(() => OtpSignupScreen());
      }
    } catch (e) {
      print(e);
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: source,
        maxWidth: 500,
        maxHeight: 500,
        imageQuality: 80,
      );

      if (image != null) {
        profileImage.value = image;
        pickedImagePath.value = image.path;
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to pick image');
    }
  }

  Future<void> fetchUserDetail(int id) async {
    isLoading.value = true;
    try {
      final resp = await authService.getUserById(id);
      if (resp.statusCode == 200) {
        // Map the 'data' part of the response to user Model
        currentUser.value = UserModel.fromJson(resp.data['data']);
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateProfile() async {
    if (currentUser.value == null) return;

    isLoading.value = true;
    try {
      // The Controller only prepares the raw data
      final Map<String, dynamic> updateData = {
        "Id": currentUser.value!.id,
        "UserName": userNameController.text.trim(),
        "Email": emailController.text.trim(),
        "PhoneNumber": mobController.text.trim(),
        "Address": addressController.text.trim(),
        "RoleId": 3,
      };

      // Pass the data and the path as a simple String
      final resp = await authService.updateUser(
        data: updateData,
        imagePath: profileImage.value?.path, // Just a String!
      );

      if (resp.statusCode == 200) {
        currentUser.value = UserModel.fromJson(resp.data['data']);
        profileImage.value = null;
        refreshEditorFields();
        Get.snackbar("Success", "Profile updated successfully");
      }
    } catch (e) {
      Get.snackbar("Update Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
