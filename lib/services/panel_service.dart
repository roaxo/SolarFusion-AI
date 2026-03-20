import 'package:dio/dio.dart';
import 'package:get/state_manager.dart';

class PanelService extends GetxService {
  final Dio _dio;
  PanelService(this._dio);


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
    return _dio.get("/api/SolarPanel/SoftDeleteAndActivate/$requestId");
  }
}
