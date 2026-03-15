import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response, MultipartFile, FormData;
import '../controllers/auth_controller.dart';

class AuthService extends GetxService {
  //added late to add the intreceptor
  late final Dio _dio;

  final Uri linkedInUrl = Uri.parse(
    'https://renewenergy.runasp.net/api/Authentication/LinkedInAuthenticationRequest',
  );
  final Uri googleUrl = Uri.parse(
    'https://renewenergy.runasp.net/api/Authentication/GoogleAuthenticationRequest',
  );

  // final authController = Get.find<AuthController>();

  @override
  void onInit() {
    super.onInit();

    _dio = Dio(
      BaseOptions(
        baseUrl: "https://renewenergy.runasp.net",
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {
          "Accept": "application/json",
          "Content-Type": "application/json",
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // ✅ FIND IT HERE: Only when a request is actually made
          final authController = Get.find<AuthController>();
          final token = authController.token.value;

          if (token.isNotEmpty) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
      ),
    );

    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        logPrint: (obj) => debugPrint(obj.toString()),
      ),
    );
  }

  Future<Response> resetPasswordRequest(String email) async {
    try {
      final resp = await _dio.post(
        "/api/Authentication/ResetPasswordRequest",
        data: {"email": email},
      );
      return resp;
    } on DioException catch (e) {
      print(e);
      throw e.response?.data['message'] ?? "Connection Error";
    }
  }

  Future<Response> sendResetOTP(String email, String otpCode) async {
    try {
      final resp = await _dio.post(
        "/api/Authentication/VerifyResetPasswordOtp",
        data: {"email": email, "otpCode": otpCode},
      );
      print(resp);
      return resp;
    } on DioException catch (e) {
      print(e);
      throw e.response?.data['message'] ?? "Connection Error";
    }
  }

  Future<Response> sendSignUpOTP(String email, String otpCode) async {
    try {
      final resp = await _dio.post(
        "/api/Authentication/VerifyRegistrationOtp",
        data: {
          "Email": email,
          "OtpCode": otpCode,
        }, // Ensure PascalCase if needed
      );

      if (resp.statusCode == 200) {
        // ✅ Access the 'data' key specifically
        // resp.data is a Map: {"statusCode": 200, ..., "data": "TOKEN_STRING"}
        String receivedToken = resp.data['data'] ?? "";

        Get.find<AuthController>().token.value = receivedToken;
        print("Token saved: ${Get.find<AuthController>().token.value}");
      }
      return resp;
    } on DioException catch (e) {
      throw e.response?.data['message'] ?? "Connection Error";
    } catch (e) {
      // This catches the 'Type Error' if you try to treat a Map as a String
      print("Error parsing token: $e");
      throw "Failed to read server response";
    }
  }

  Future<Response> verifySignIn(String email, String password) async {
    try {
      final resp = await _dio.post(
        "/api/Authentication/SignIn",
        data: {"email": email, "password": password},
      );
      return resp;
    } on DioException catch (e) {
      print(e);
      throw e.response?.data['message'] ?? "Connection Error";
    }
  }

  Future<Response> resetPassword(
    String email,
    String password,
    String confPass,
  ) async {
    try {
      final resp = await _dio.post(
        "/api/Authentication/ResetPassword",
        data: {
          "email": email,
          "password": password,
          "confirmPassword": confPass,
        },
      );
      return resp;
    } on DioException catch (e) {
      print(e);
      throw e.response?.data['message'] ?? "Connection Error";
    }
  }

  Future<Response> verifySignUp(
    String name,
    String userName,
    String email,
    String phoneNumber,
    String password,
    String confPass,
    String imagePath,
  ) async {
    try {
      FormData formData = FormData.fromMap({
        "Name": name,
        "UserName": userName,
        "Email": email,
        "PhoneNumber": phoneNumber,
        "password": password,
        "ConfirmPassword": confPass,

        // 2. Handle the image file conversion
        if (imagePath.isNotEmpty)
          "ProfileimageFile": await MultipartFile.fromFile(
            imagePath,
            filename: imagePath.split('/').last, // Gets the actual filename
          ),
      });

      final resp = await _dio.post(
        "/api/Authentication/SignUp",
        data: formData,
      );
      return resp;
    } on DioException catch (e) {
      print(e);
      throw e.response?.data['message'] ?? "Connection Error";
    }
  }

  Future<Response> getUserById(int id) async {
    try {
      final resp = await _dio.get("/api/User/GetById/$id");
      print(resp.data);
      return resp;
    } on DioException catch (e) {
      print("Get User Error: ${e.response?.data}");
      throw e.response?.data['message'] ?? "Failed to load user data";
    }
  }

  Future<Response> updateUser({
    required Map<String, dynamic> data,
    String? imagePath,
  }) async {
    try {
      FormData formData = FormData.fromMap(data);

      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(
          MapEntry(
            "ProfileImage",
            await MultipartFile.fromFile(
              imagePath,
              filename: imagePath.split('/').last,
            ),
          ),
        );
      }

      return await _dio.put("/api/User/Update", data: formData);
    } on DioException catch (e) {
      // Error handling remains here
      throw e.response?.data['Message'] ?? "Update failed";
    }
  }

  


}


  

//   Future<Response> updateUser(dynamic formData) async {
//     try {
//       final resp = await _dio.put("/api/User/Update", data: formData);
//       return resp;
//     } on DioException catch (e) {
//       if (e.response?.data['Errors'] != null) {
//         List errors = e.response?.data['Errors'];
//         throw errors.join(", ");
//       }
//       throw e.response?.data['Message'] ?? "Update failed";
//     }
//   }
// }
  












    // int numOfHighDevices,
    // int numOfHomeResident,
    // double roofArea,
    // double placeArea,
    // double lng,
    // double lat,

          // "NumberOfhighDeviceNumber":numOfHighDevices,
          // "NumberOfHomeResident" : numOfHomeResident,
          // "RoofArea":roofArea,
          // "PlaceArea" : placeArea,
          // "Lng" : lng, 
          // "Lat" : lat
          // Row(
                //   children: [
                //     Expanded(
                //       child: CustomTextfield(
                //         hintText: "High Devices",
                //         controller: authController.numOfHighDevicesController,
                //         keyboardType: TextInputType.number,
                //       ),
                //     ),
                //     const SizedBox(width: 15),
                //     Expanded(
                //       child: CustomTextfield(
                //         hintText: "Residents",
                //         controller: authController.numOfHomeResidentController,
                //         keyboardType: TextInputType.number,
                //       ),
                //     ),
                //   ],
                // ),
                // const SizedBox(height: 25),
                // Row(
                //   children: [
                //     Expanded(
                //       child: CustomTextfield(
                //         hintText: "Roof Area (sq)",
                //         controller: authController.roofAreaController,
                //         keyboardType: TextInputType.number,
                //       ),
                //     ),
                //     const SizedBox(width: 15),
                //     Expanded(
                //       child: CustomTextfield(
                //         hintText: "Place Area (sq)",
                //         controller: authController.placeAreaController,
                //         keyboardType: TextInputType.number,
                //       ),
                //     ),
                //   ],
                // ),