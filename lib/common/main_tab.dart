import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/widgets/tab_button.dart';

import '../controllers/main_tab_controller.dart';

class MainTabScreen extends StatelessWidget {
  MainTabScreen({super.key});

  final controller = Get.put(MainTabController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => PageStorage(
          bucket: controller.storageBucket,
          child: controller.currentPage,
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
      floatingActionButtonLocation:
          FloatingActionButtonLocation.miniCenterDocked,
      floatingActionButton: SizedBox(
        width: 60,
        height: 60,
        child: Obx(
          () => FloatingActionButton(
            onPressed: () => controller.selectTab(2),
            shape: const CircleBorder(),
            backgroundColor: controller.selectedTab.value == 2
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.outlineVariant,
            child: Image.asset(
              "assets/images/tab_home.png",
              width: 30,
              height: 30,
            ),
          ),
        ),
      ),

      bottomNavigationBar: Obx(
        () => BottomAppBar(
          surfaceTintColor: Theme.of(context).colorScheme.surface,
          shadowColor: Theme.of(context).colorScheme.shadow,
          elevation: 1,
          notchMargin: 12,

          height: 64,
          shape: const CircularNotchedRectangle(),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TabButton(
                  onTap: () => controller.selectedTab(4),
                  title: "Order",
                  icon: "assets/images/tab_more.png",
                  isSelected: controller.selectedTab.value == 4,
                ),
                TabButton(
                  onTap: () => controller.selectedTab(3),
                  title: "Profile",
                  icon: "assets/images/tab_profile.png",
                  isSelected: controller.selectedTab.value == 3,
                ),

                const SizedBox(width: 40, height: 40),

                TabButton(
                  onTap: () => controller.selectedTab(1),
                  title: "Requests",
                  icon: "assets/images/tab_offer.png",
                  isSelected: controller.selectedTab.value == 1,
                ),

                TabButton(
                  onTap: () => controller.selectedTab(0),
                  title: "Panels",
                  icon: "assets/images/tab_menu.png",
                  isSelected: controller.selectedTab.value == 0,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
