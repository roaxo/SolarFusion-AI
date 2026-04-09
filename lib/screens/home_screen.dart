import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  // final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("homescreen", style: TextStyle(color: Colors.black)),
        // Text(Get.find<AuthController>().token.value)
      ),
    );
  }
}
