import 'package:dio/dio.dart';
import 'package:notesapp/Models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthServices {
  static Dio dio = Dio();
  static const String baseUrl = "https://notesapiapp.runasp.net/api";

  static Future<AuthModel> loginData({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "$baseUrl/Auth/login",
        data: {"email": email, "password": password},
      );

      AuthModel model = AuthModel.fromJSon(response.data);

      if (model.status) {
        SharedPreferences prefs = await SharedPreferences.getInstance();

        await prefs.setString(
          "token",
          model.data!["token"],
        ); // i want only token
        // await prefs.setInt("id", model.data!["user"]["id"]);
        // await prefs.setString("name", model.data!["user"]["name"]);
        // await prefs.setString("email", model.data!["user"]["email"]);
      }

      return model;
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }

  static Future<AuthModel> signUpData({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "$baseUrl/Auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      return AuthModel.fromJSon(response.data);
    } on DioException catch (dioError) {
      throw Exception("Dio Error: ${dioError.message}");
    } catch (error) {
      throw Exception("Other error: ${error.toString()}");
    }
  }
}
