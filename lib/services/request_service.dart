import 'package:dio/dio.dart';
import 'package:get/state_manager.dart';

class RequestService extends GetxService {
  final Dio _dio;
  RequestService(this._dio);

  Future<Response> sendRequest(Map<String, dynamic> placeData) async {
    return _dio.post("/api/OwnerPlaceInfo/SendRequest", data: placeData);
  }

  Future<Response> fetchRequests(Map<String, dynamic> pastRequests) async {
    return _dio.post(
      "/api/OwnerPlaceInfo/GetPaginatedList",
      data: pastRequests,
    );
  }

  Future<Response> acceptRequest(int requestId) async {
    return _dio.put("/api/OwnerPlaceInfo/RoleAcceptRequest/$requestId");
  }

  Future<Response> rejectRequest(Map<String, dynamic> rejectData) async {
    return _dio.put(
      "/api/OwnerPlaceInfo/RoleRejectRequest",
      data: rejectData,
      options: Options(contentType: 'application/json'),
    );
  }

  Future<Response> fetchPanels(Map<String, dynamic> panelData) async {
    return _dio.post("/api/SolarPanel/GetPaginatedList", data: panelData);
  }

  Future<Response> updatePanel(Map<String, dynamic> panelData) async {
    return _dio.put(
      "/api/SolarPanel/Update",
      data: panelData,
      options: Options(contentType: 'application/json'),
    );
  }

  Future<Response> deletePanel(int requestId) async {
    return _dio.get("/api/SolarPanel/SoftDeleteAndActivate/{id}");
  }

  Future<Response> getPlaceTypeDropDown() async {
    return _dio.get('/api/OwnerPlaceInfo/GetPlaceTypeDropDownList');
  }
}
