// Services/profile_services.dart
import 'package:dio/dio.dart';
import 'package:notesapp/Models/profile_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileServices {
  static final Dio dio = Dio();
  static const String baseUrl = "https://notesapiapp.runasp.net/api";

  static Future<Options> _authOptions() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");
    return Options(headers: {"Authorization": "Bearer $token"});
  }

  // GET
  static Future<ProfileModel> getProfile() async {
    try {
      final response = await dio.get(
        "$baseUrl/Profile",
        options: await _authOptions(),
      );
      return ProfileModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception("Dio Error: ${e.message}");
    }
  }

  // PUT (we don't read the response body)
  static Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    try {
      await dio.put(
        "$baseUrl/Profile",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
        },
        options: await _authOptions(),
      );
    } on DioException catch (e) {
      throw Exception("Dio Error: ${e.message}");
    }
  }
}