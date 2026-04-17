import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:solarfusion/screens/home_screen.dart';
import 'package:solarfusion/screens/panels_installed_screen.dart';
import 'package:solarfusion/screens/panels_ordered_screen.dart';
import 'package:solarfusion/screens/order_panel_screen.dart';

import '../screens/profile_screen.dart';


class MainTabController extends GetxController{
    final selectedTab = 2.obs;
     final PageStorageBucket storageBucket = PageStorageBucket();

    
  Widget get currentPage {
    switch (selectedTab.value) {
      case 0:
        return  PanelsInstalledScreen();
      case 1:
        return  PanelsOrderedScreen();
      case 2:
        return  HomeScreen();
      case 3:
        return  ProfileScreen();
      case 4:
        return  OrderPanelScreen();
      default:
        return  HomeScreen();
    }
  }

  void selectTab(int index){
    selectedTab.value = index;
  }

}

