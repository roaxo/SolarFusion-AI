import 'package:dio/dio.dart';
import 'package:get/get.dart' hide Response, MultipartFile, FormData;

class AuthService extends GetxService {
  final Dio _dio;
  AuthService(this._dio);

  final Uri linkedInUrl = Uri.parse(
    'https://renewenergy.runasp.net/api/Authentication/LinkedInAuthenticationRequest',
  );
  final Uri googleUrl = Uri.parse(
    'https://renewenergy.runasp.net/api/Authentication/GoogleAuthenticationRequest',
  );

  Future<Response> resetPasswordRequest(String email) async {
    return _dio.post(
      '/api/Authentication/ResetPasswordRequest',
      data: {'email': email},
    );
  }

  Future<Response> sendResetOTP(String email, String otpCode) async {
    return _dio.post(
      '/api/Authentication/VerifyResetPasswordOtp',
      data: {'email': email, 'otpCode': otpCode},
    );
  }

  Future<Response> sendSignUpOTP(String email, String otpCode) async {
    return _dio.post(
      '/api/Authentication/VerifyRegistrationOtp',
      data: {'Email': email, 'OtpCode': otpCode},
    );
  }

  Future<Response> signIn(String email, String password) async {
    return _dio.post(
      '/api/Authentication/SignIn',
      data: {'email': email, 'password': password},
    );
  }

  Future<Response> signOut() async {
    return _dio.post('/api/Authentication/Logout');
  }

  Future<Response> signUp({
    required String name,
    required String userName,
    required String email,
    required String phoneNumber,
    required String password,
    required String confirmPassword,
    String? imagePath,
  }) async {
    final formData = FormData.fromMap({
      'Name': name,
      'UserName': userName,
      'Email': email,
      'PhoneNumber': phoneNumber,
      'Password': password,
      'ConfirmPassword': confirmPassword,
      if (imagePath != null && imagePath.isNotEmpty)
        'ProfileimageFile': await MultipartFile.fromFile(
          imagePath,
          filename: imagePath.split('/').last,
        ),
    });
    return _dio.post('/api/Authentication/SignUp', data: formData);
  }

  Future<Response> resetPassword({
    required String email,
    required String password,
    required String confirmPassword,
  }) async {
    return _dio.post(
      '/api/Authentication/ResetPassword',
      data: {
        'email': email,
        'password': password,
        'confirmPassword': confirmPassword,
      },
    );
  }

  Future<Response> getUserById(int id) async {
    return _dio.get('/api/User/GetById/$id');
  }

    Future<Response> updateUser({
      required Map<String, dynamic> data,
      String? imagePath,
    }) async {
      final formData = FormData.fromMap(data);
      if (imagePath != null && imagePath.isNotEmpty) {
        formData.files.add(MapEntry(
          'ProfileImageFile',
          await MultipartFile.fromFile(
            imagePath,
            filename: imagePath.split('/').last,
          ),
        ));
      }
    return _dio.put('/api/User/Update', data: formData, options: Options(responseType: ResponseType.json));
  }
}