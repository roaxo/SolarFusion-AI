import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/on_board_controller.dart';

class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key}); // Added const and super.key

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  final controller = Get.put(OnBoardController());

  final List<Map<String, String>> pageArr = [
    {
      "title": "Monitor Your Power Usage",
      "subtitle":
          "Track your electricity consumption in real-time \n Analyze your daily, weekly, and monthly energy patterns",
      "image": "assets/images/on_boarding_1.png",
    },
    {
      "title": "Harness Renewable Energy",
      "subtitle":
          "Switch to solar power \n Reduce your carbon footprint and save money on electricity bills",
      "image": "assets/images/on_boarding_2.png",
    },
    {
      "title": "Smart Energy Analytics",
      "subtitle":
          "Get insights into your solar panel performance \n Optimize your energy consumption with smart recommendations",
      "image": "assets/images/on_boarding_3.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.sizeOf(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: PageView.builder(
                controller: controller.controller,
                itemCount: pageArr.length,
                onPageChanged: controller.onPageChanged,
                itemBuilder: (context, index) {
                  var pObj = pageArr[index];
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: media.width,
                        height: media.width * 0.7, // Slightly adjusted height
                        alignment: Alignment.center,
                        child: Image.asset(
                          pObj["image"]!,
                          width: media.width * 0.65,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 35),
                      Text(
                        pObj["title"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: colorScheme.onSurface,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        pObj["subtitle"]!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: colorScheme.tertiary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Indicators + Button
            Column(
              children: [
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: pageArr.asMap().entries.map((entry) {
                      int index = entry.key;
                      bool isSelected = index == controller.selectPage.value;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        height: 8,
                        width: isSelected ? 20 : 8, // Expanded indicator for active page
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colorScheme.primary
                              : colorScheme.tertiary.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.all(25),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: controller.nextPage,
                      child: const Text("Next"),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}