import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../services/auth_service.dart';

class RequestController extends GetxController{
  final authService = Get.find<AuthService>();

  final numOfHighDevicesController = TextEditingController();
  final numOfHomeResidentController = TextEditingController();
  final roofAreaController = TextEditingController();
  final placeAreaController = TextEditingController();
  final addressController = TextEditingController();
}