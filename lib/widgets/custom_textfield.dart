import 'package:flutter/material.dart';

import 'package:get/get.dart';


class CustomTextfield extends StatelessWidget {
  final TextEditingController controller;

  final String hintText;

  final TextInputType? keyboardType;

  final bool obscureText;

  final String? title;

  final Widget? suffixIcon;

  Color? fillColor;

  CustomTextfield({
    Key? key,

    required this.controller,

    required this.hintText,

    this.keyboardType,

    this.obscureText = false,

    this.title,

    this.suffixIcon,

    this.fillColor,
  }) : super(key: key);

  final hasText = false.obs;

  @override
  Widget build(BuildContext context) {
    controller.addListener(() {
      hasText.value = controller.text.isNotEmpty;
    });

    return Obx(
      () => TextField(
        controller: controller,

        keyboardType: keyboardType,

        obscureText: obscureText,

        decoration: InputDecoration(
          labelText: title,

          floatingLabelBehavior: FloatingLabelBehavior.always,

          filled: true,

          fillColor: Theme.of(context).colorScheme.surfaceVariant,

          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,

            vertical: 12,
          ),


          suffixIcon: suffixIcon,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),

            borderSide: BorderSide(
              color: hasText.value ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outlineVariant,

              width: 1.5,
            ),
          ),


          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),

            borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
          ),

          hintText: hintText,

          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.onTertiary.withValues(alpha: 0.7),
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

