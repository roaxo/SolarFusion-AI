import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:solarfusion/models/request_model.dart';
import 'package:solarfusion/screens/location_picker_screen.dart';
import 'package:solarfusion/screens/thank_you_screen.dart';
import 'package:solarfusion/services/request_service.dart';

class RequestController extends GetxController {
  final reqService = Get.find<RequestService>();
  var isLoading = false.obs;

  final numOfHighDevicesController = TextEditingController();
  final numOfHomeResidentController = TextEditingController();
  final roofAreaController = TextEditingController();
  final placeAreaController = TextEditingController();
  final addressController = TextEditingController();
  var locationPicked = false.obs;
  var pickedLocation = const LatLng(31.1107, 30.9388).obs;
  var selectedPlaceTypeCode = 0.obs; // 0 = Home, 1 = Factory
  final placeTypeOptions = {0: 'Home', 1: 'Factory'};

  var requestList = <RequestModel>[].obs;
  int currentPage = 1;
  var hasNextPage = true;
  var showPending = true.obs;

  @override
  void onClose() {
    numOfHighDevicesController.dispose();
    numOfHomeResidentController.dispose();
    roofAreaController.dispose();
    placeAreaController.dispose();
    addressController.dispose();
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();
    fetchRequests();
  }

  Future<void> openMapPicker() async {
    final LatLng? result = await Get.to(() => LocationPickerScreen());
    if (result != null) {
      pickedLocation.value = result;
      locationPicked.value = true;
    }
  }

  Future<void> submitDetails() async {
    if (!locationPicked.value) {
      Get.snackbar('Missing location', 'Please pick a location on the map');
      return;
    }
    isLoading.value = true;
    try {
      final placeData = {
        'numberOfhighDeviceNumber':
            num.tryParse(numOfHighDevicesController.text) ?? 0,
        'numberOfHomeResident':
            num.tryParse(numOfHomeResidentController.text) ?? 0,
        'roofArea': num.tryParse(roofAreaController.text) ?? 0,
        'placeArea': num.tryParse(placeAreaController.text) ?? 0,
        'lat': pickedLocation.value.latitude,
        'lng': pickedLocation.value.longitude,
        'address': addressController.text,
        'placeTypeCode': selectedPlaceTypeCode.value,
      };
      final resp = await reqService.sendRequest(placeData);

      if (resp.statusCode == 200) {
        // Get.snackbar('Success', 'Request submitted successfully');

        Get.bottomSheet(
          const ThankYouScreen(),
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
        );
      
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchRequests({bool isRefresh = false}) async {
    if (isRefresh) {
      currentPage = 1;
      hasNextPage = true;
      requestList.clear();
    }

    //if it's loading or no more data exsists
    if (isLoading.value || !hasNextPage) return;

    isLoading.value = true;

    try {
      final pastRequests = {
        'pageNumber': currentPage,
        'pageSize': 5,
        'pending': showPending.value,
      };
      final resp = await reqService.fetchRequests(pastRequests);

      if (resp.statusCode == 200) {
        final paginationData = resp.data['data'];
        final List rewRequests = paginationData['data'];

        final List<RequestModel> newRequests = rewRequests
            .map((item) => RequestModel.fromJson(item))
            .toList();
        requestList.addAll(newRequests);
        hasNextPage = paginationData['hasNextPage'];

        if (hasNextPage) currentPage++;
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void switchTab(bool pending) {
    if (showPending.value == pending) return;
    showPending.value = pending;
    fetchRequests(isRefresh: true);
  }
}
