import 'package:flutter/widgets.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:solarfusion/screens/location_picker_screen.dart';
import 'package:solarfusion/services/request_service.dart';

class RequestController extends GetxController {
  final numOfHighDevicesController = TextEditingController();
  final numOfHomeResidentController = TextEditingController();
  final roofAreaController = TextEditingController();
  final placeAreaController = TextEditingController();
  final addressController = TextEditingController();

  final reqService = Get.find<RequestService>();

  //كفرالشيخ الحبيبة
  var isLoading = false.obs;
  var locationPicked = false.obs;
  var pickedLocation = const LatLng(31.1107, 30.9388).obs;
  var selectedPlaceTypeCode = 0.obs; // 1 = Home, 2 = Factory
  final placeTypeOptions = {0: 'Home', 1: 'Factory'};


 Future<void> openMapPicker() async {
    final LatLng? result = await Get.to(() =>  LocationPickerScreen());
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
     final resp =  await reqService.sendRequest(placeData);

     if(resp.statusCode == 200){
            Get.snackbar('Success', 'Request submitted successfully');

     }

    } catch (e) {
      print( e.toString());
    } finally {
      isLoading.value = false;
    }
  }

   @override
  void onClose() {
    numOfHighDevicesController.dispose();
    numOfHomeResidentController.dispose();
    roofAreaController.dispose();
    placeAreaController.dispose();
    addressController.dispose();
    super.onClose();
  }

}
