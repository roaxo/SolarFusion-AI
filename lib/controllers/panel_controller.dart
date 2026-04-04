import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:solarfusion/controllers/auth_controller.dart';
import 'package:solarfusion/models/panel_model.dart';
import 'package:solarfusion/services/panel_service.dart';

class PanelController extends GetxController {
  final panelService = Get.find<PanelService>();

  var panelList = <PanelModel>[].obs;
  int currentPg = 1;
  var hasNextPg = true.obs;
  var isLoading = false.obs;

  final TextEditingController idCtrl = TextEditingController();
  final nameCtrl = TextEditingController();
  final panelSerialCtrl = TextEditingController();
  final areaCtrl = TextEditingController();
  final lngCtrl = TextEditingController();
  final latCtrl = TextEditingController();
  final priceCtrl = TextEditingController();
  final abilityCtrl = TextEditingController();
  final requestIdCtrl = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    final token = Get.find<AuthController>().token.value;
    if (token.isNotEmpty) fetchPanels();
  }

  Future<void> fetchPanels({bool isRefresh = false}) async {
    if (isRefresh) {
      currentPg = 1;
      hasNextPg.value = true;
      panelList.clear();
    }

    if (isLoading.value || !hasNextPg.value) return;
    isLoading.value = true;

    try {
      final panelData = {'pageNumber': currentPg, 'pageSize': 5};
      final resp = await panelService.fetchPanels(panelData);

      if (resp.statusCode == 200) {
        final paginationData = resp.data['data'];
        final List rawPanels = paginationData['data'];

        panelList.addAll(
          rawPanels.map((item) => PanelModel.fromJson(item)).toList(),
        );

        hasNextPg.value = paginationData['hasNextPage'];
        if (hasNextPg.value) currentPg++;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updatePanel(int id) async {
    final panelSerial = panelSerialCtrl.text.trim();
    final area = double.tryParse(areaCtrl.text) ?? 0.0;
    final lng = double.tryParse(lngCtrl.text) ?? 0.0;
    final lat = double.tryParse(latCtrl.text) ?? 0.0;
    final price = double.tryParse(priceCtrl.text) ?? 0.0;
    final ability = double.tryParse(abilityCtrl.text) ?? 0.0;
    final requestId = int.tryParse(requestIdCtrl.text) ?? 0.0;

    try {
      final panelData = {
        "id": id,
        "name": "string",
        "nameLocalization": "string",
        "panelSerial": panelSerial,
        "area": area,
        "lng": lng,
        "lat": lat,
        "price": price,
        "ability": ability,
        "requestId": requestId,
      };
      final resp = await panelService.updatePanel(panelData);
      print(resp);
      if (resp.statusCode == 200) {
        Get.snackbar("sent", "Panel Data are Updated");
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> deletePanel(int requestId) async {
    isLoading.value = true;
    // final token = Get.find<AuthController>().token.value;
    // print("REQUEST ID: $requestId");
    try {
      // print(requestId);
      final resp = await panelService.deletePanel(requestId);
      // print(resp);

      if (resp.statusCode == 200) {
        panelList.removeWhere((item) => item.id == requestId);
        Get.snackbar("sent", "panel is deleted");
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
