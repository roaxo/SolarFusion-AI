import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:solarfusion/screens/home_screen.dart';
import 'package:solarfusion/screens/panel_screen.dart';
import 'package:solarfusion/screens/past_requests_screen.dart';
import 'package:solarfusion/screens/request_panel_screen.dart';

import '../screens/placeholder_screen.dart';
import '../screens/profile_screen.dart';


class MainTabController extends GetxController{
    final selectedTab = 2.obs;
     final PageStorageBucket storageBucket = PageStorageBucket();

    
  Widget get currentPage {
    switch (selectedTab.value) {
      case 0:
        return  PanelScreen();
      case 1:
        return  PastRequestsScreen();
      case 2:
        return  HomeScreen();
      case 3:
        return  ProfileScreen();
      case 4:
        return  RequestPanelScreen();
      default:
        return  PlaceholderScreen();
    }
  }

  void selectTab(int index){
    selectedTab.value = index;
  }

}

