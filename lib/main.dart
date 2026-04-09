import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:solarfusion/common/dio_client.dart';
import 'package:solarfusion/common/theme.dart';
import 'package:solarfusion/controllers/panel_controller.dart';
import 'package:solarfusion/controllers/request_controller.dart';
import 'package:solarfusion/controllers/theme_controller.dart';
import 'package:solarfusion/screens/OTP_signUp_screen.dart';
import 'package:solarfusion/screens/request_panel_screen.dart';
import 'package:solarfusion/screens/sign_in_screen.dart';
import 'package:solarfusion/services/panel_service.dart';
import 'package:solarfusion/services/request_service.dart';
import 'screens/splash_screen.dart';
import 'services/auth_service.dart';
import 'controllers/auth_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);


  Get.put(ThemeController());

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
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(
      () => GetMaterialApp(
        theme: lightMode,
        darkTheme: darkMode,
        themeMode: themeController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        debugShowCheckedModeBanner: false,
        defaultTransition: Transition.fade,
        transitionDuration: const Duration(milliseconds: 400),
        home:SplashScreen()
        // RequestPanelScreen(),
        //  SplashScreen(),
      ),
    );
  }
}
