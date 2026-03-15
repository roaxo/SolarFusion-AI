import 'package:dio/dio.dart';
import 'package:get/state_manager.dart';

class RequestService extends GetxService{
  final Dio _dio;
  RequestService(this._dio);

  Future<Response> sendRequest(Map<String, dynamic> placeData) async{
    try{
      final resp = await _dio.post("/api/OwnerPlaceInfo/SendRequest");
    }
  }

}