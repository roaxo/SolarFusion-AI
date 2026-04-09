import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DropdownGovernate extends StatelessWidget {
  DropdownGovernate({super.key});
  @override
  final List<String> egyptGovernorates = [
    "Cairo",
    "Giza",
    "Alexandria",
    "Dakahlia",
    "Red Sea",
    "Behira",
    "Fayoum",
    "Gharbia",
    "Ismailia",
    "Monufia",
    "Minya",
    "Qalyubia",
    "New Valley",
    "Suez",
    "Sharqia",
    "Sohag",
    "South Sinai",
    "North Sinai",
    "Qena",
    "Kafr El Sheikh",
    "Matrouh",
    "Luxor",
    "Aswan",
    "Assiut",
    "Beni Suef",
    "Port Said",
    "Damietta",
  ];

  final selectedGovern = "".obs;

  Widget build(BuildContext context) {
    return Obx(
      () => Container(
        decoration: BoxDecoration(
          // color: TColor.textfield,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color: selectedGovern.value.isNotEmpty
                ? Theme.of(context).colorScheme.primary
                : Colors.transparent,
            width: 1.2,
          ),
        ),

        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: DropdownButtonHideUnderline(
          child: DropdownButtonFormField<String>(
            isExpanded: true,
            menuMaxHeight: 300,
            borderRadius: BorderRadius.circular(20),
            dropdownColor: Theme.of(context).colorScheme.surfaceVariant,
            icon: Icon(
              Icons.keyboard_arrow_down,
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
            value: selectedGovern.value == "" ? null : selectedGovern.value,

            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
            hint: Text(
              "Select Governorate",
              style: TextStyle(
                color: Theme.of(context).colorScheme.outlineVariant,
                fontSize: 14,
              ),
            ),
            items: egyptGovernorates.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                // alignment: AlignmentDirectional
                //     .centerEnd, // Aligns text to the left for LTR
                child: Text(
                  value,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 15,
                  ),
                ),
              );
            }).toList(),

            onChanged: (newValue) {
              selectedGovern.value = newValue ?? "";
            },
          ),
        ),
      ),
    );
  }
}
