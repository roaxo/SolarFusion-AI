import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/common/dio_client.dart';
import 'package:solarfusion/common/theme.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/controllers/request_controller.dart';
import 'package:solarfusion/screens/alt_welcome_screen.dart';
import 'package:solarfusion/screens/request_panel_screen.dart';
import 'package:solarfusion/services/panel_service.dart';
import 'package:solarfusion/services/request_service.dart';
import 'common/Tcolor.dart';
import 'screens/OTP_reset_screen.dart';
import 'screens/reset_pass_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';

import 'controllers/auth_controller.dart';

void main() {
  Get.put<Dio>(DioClient.createDio());

  Get.put(AuthService(Get.find<Dio>()));
  Get.put(AuthController());

  Get.put(RequestService(Get.find<Dio>()));
  Get.put(RequestController());

  Get.put(PanelService(Get.find<Dio>()));
  Get.put(PanelController());

  // Get.lazyPut(() => AuthService(Get.find<Dio>()));
  // Get.lazyPut(() => RequestService(Get.find<Dio>()));
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fade,
      transitionDuration: const Duration(milliseconds: 400),
      home: AltWelcomeScreen(),

      // SplashScreen(),
      // RequestPanelScreen(),
      theme: lightMode,

      // ThemeData(
      //   fontFamily: "Metropolis",
      // brightness: Brightness.light,
      // scaffoldBackgroundColor: TColor.uiSecondary,
      // primaryColor: TColor.primary,
      // colorScheme: const ColorScheme.light(
      //   primary: Color(0xffbb9f04),
      //   secondary: Color(0xffFFD700),
      //   surface: Color(0xffffffff),
      //   onPrimary: Color(0xffffffff),
      //   onSecondary: Color(0xff111111),
      //   onSurface: Color(0xff111111),
      // ),
      // appBarTheme: const AppBarTheme(
      //   backgroundColor: Color(0xffffffff),
      //   elevation: 0,
      //   iconTheme: IconThemeData(color: Color(0xff111111)),
      //   titleTextStyle: TextStyle(
      //     color: Color(0xff111111),
      //     fontSize: 20,
      //     fontWeight: FontWeight.w600,
      //   ),
      // ),
      // elevatedButtonTheme: ElevatedButtonThemeData(
      //   style: ElevatedButton.styleFrom(
      //     backgroundColor: const Color(0xffbb9f04),
      //     foregroundColor: const Color(0xffffffff),
      //   ),
      // ),
    );
  }
}
