import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:solarfusion/controllers/auth_controller.dart';
import 'package:solarfusion/models/places_model.dart';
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
  final reasonController = TextEditingController();

  var locationPicked = false.obs;
  var pickedLocation = const LatLng(31.1107, 30.9388).obs;
  var currentStep = 1.obs;

  var pendingList = <RequestModel>[].obs;
  var historyList = <RequestModel>[].obs;
  int currentPage = 1;
  var hasNextPage = true;
  var showPending = true.obs;

  var placeTypes = <PlacesModel>[].obs;
  var selectedPlace = 0.obs;

  @override
  void onClose() {
    numOfHighDevicesController.dispose();
    numOfHomeResidentController.dispose();
    roofAreaController.dispose();
    placeAreaController.dispose();
    addressController.dispose();
    numOfHighDevicesController.removeListener(_updateStep);
    numOfHomeResidentController.removeListener(_updateStep);
    roofAreaController.removeListener(_updateStep);
    placeAreaController.removeListener(_updateStep);
    addressController.removeListener(_updateStep);
    super.onClose();
  }

  @override
  void onInit() {
    super.onInit();

    numOfHighDevicesController.addListener(_updateStep);
    numOfHomeResidentController.addListener(_updateStep);
    roofAreaController.addListener(_updateStep);
    placeAreaController.addListener(_updateStep);
    addressController.addListener(_updateStep);

    ever(locationPicked, (_) => _updateStep());

    final token = Get.find<AuthController>().token.value;
    if (token.isNotEmpty) fetchRequests();
    if (token.isNotEmpty) fetchPlaces();
  }

  void _updateStep() {
    final hasDetails =
        numOfHighDevicesController.text.isNotEmpty &&
        numOfHomeResidentController.text.isNotEmpty &&
        roofAreaController.text.isNotEmpty &&
        placeAreaController.text.isNotEmpty &&
        addressController.text.isNotEmpty;

    final hasLocation = locationPicked.value;

    if (hasDetails && hasLocation) {
      currentStep.value = 3;
    } else if (hasDetails) {
      currentStep.value = 2;
    } else {
      currentStep.value = 1;
    }
  }

Future<void> fetchPlaces() async {
  isLoading.value = true;
  try {
    final resp = await reqService.getPlaceTypeDropDown();
    
    // Check if the data exists where you expect it
    if (resp.statusCode == 200 && resp.data != null) {
      final List? rawData = resp.data['data']; // Ensure this matches your API structure
      
      if (rawData != null) {
        // assignAll is the standard for GetX RxLists
        placeTypes.assignAll(
          rawData.map((e) => PlacesModel.fromJson(e)).toList()
        );

        if (placeTypes.isNotEmpty) {
          selectedPlace.value = placeTypes.first.id;
        }
      } else {
        print("API Success but 'data' field is null/empty");
      }
    }
  } catch (e) {
    print("Error loading types: $e");
  } finally {
    isLoading.value = false;
  }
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
        'placeTypeCode': selectedPlace.value ?? 0,
      };
      final resp = await reqService.sendRequest(placeData);

      if (resp.statusCode == 200) {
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

      if (showPending.value) {
        pendingList.clear();
      } else {
        historyList.clear();
      }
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

        if (showPending.value) {
          pendingList.addAll(newRequests);
        } else {
          historyList.addAll(newRequests);
        }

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

  Future<void> sendAccept(int requestId) async {
    isLoading.value = true;
    try {
      final resp = await reqService.acceptRequest(requestId);

      if (resp.statusCode == 200) {
        pendingList.removeWhere((item) => item.id == requestId);
        Get.snackbar("sent", "request is accepted");
      }
    } catch (e) {
      if (e is DioException) {
        print("STATUS: ${e.response?.statusCode}");
      }
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> sendreject(int requestId, String rejectReason) async {
    try {
      final rejectData = {
        "requestId": requestId,
        "rejectionReason": rejectReason,
      };
      final resp = await reqService.rejectRequest(rejectData);
      print(resp);
      if (resp.statusCode == 200) {
        pendingList.removeWhere((item) => item.id == requestId);
        reasonController.clear();
        Get.snackbar("sent", "request is rejected");
      }
    } catch (e) {
      print(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  void goToStep(int step) {
    currentStep.value = step;
  }
}
