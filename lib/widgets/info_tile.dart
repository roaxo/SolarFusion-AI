import 'package:flutter/material.dart';
import 'package:solarfusion/common/Tcolor.dart';

class InfoTIle extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const InfoTIle({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 14, color: TColor.primary),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(color: TColor.placeholder, fontSize: 11),
              ),
              Text(
                value,
                style: TextStyle(
                  color: TColor.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
