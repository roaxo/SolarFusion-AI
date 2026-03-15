import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../screens/home_screen.dart';
import '../screens/sign_up_screen.dart';

class OnBoardController extends GetxController {
  var selectPage = 0.obs;
  final PageController controller = PageController();

  void onPageChanged(int indx) {
    selectPage.value = indx;
  }

  void nextPage() {
    if (selectPage.value >= 2) {
      Get.offAll(() => SignUpScreen());
    } else {
      selectPage.value++;
      controller.animateToPage(
        selectPage.value,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }
}
