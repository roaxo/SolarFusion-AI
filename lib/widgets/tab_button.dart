import 'package:flutter/material.dart';

class TabButton extends StatelessWidget {
  final void Function()? onTap;
  final String title;
  final String icon;
  final bool isSelected;
  TabButton({
    super.key,
    required this.onTap,
    required this.title,
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            width: 15,
            height: 15,
            color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? colorScheme.primary : colorScheme.outlineVariant,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

