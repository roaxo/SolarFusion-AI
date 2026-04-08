// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class WelcomeButton extends StatelessWidget {
  const WelcomeButton({
    super.key,
    required this.buttonText, // Marked as required
    required this.color, // Marked as required
    this.onTap, // Optional
    this.textColor,
  });

  final String buttonText; // Removed the '?'
  final Widget? onTap;
  final Color? color; // Removed the '?'
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
      if (onTap != null) {
        Get.to(() => onTap!); 
      }
    },
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.only(topLeft: Radius.circular(50)),
        ),

        child: Text(
          buttonText,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 20.0,
            fontWeight: FontWeight.bold,
            color: textColor!,
          ),
        ),
      ),
    );
  }
}
