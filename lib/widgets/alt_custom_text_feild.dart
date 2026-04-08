import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/common/theme.dart';

class AltCustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hintText;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?) validator;

  AltCustomTextField({
    Key? key,
    required this.controller,
    required this.label,
    required this.hintText,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    required this.validator,
  }) : super(key: key);

  final hasText = false.obs;

  @override
  Widget build(BuildContext context) {
    controller.addListener(() {
      hasText.value = controller.text.isNotEmpty;
    });
    return Obx(
      () => TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          label: Text(label),
          hintText: hintText,
          hintStyle: const TextStyle(color: Colors.black26),

          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.black12),
            borderRadius: BorderRadius.circular(10),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: hasText.value
                  ? lightColorScheme.primary
                  : Colors.grey,

              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
