import 'package:dio/dio.dart';
import 'package:notesapp/Models/note_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotesService {
  static Dio dio = Dio(); // Create a Dio instance for handling HTTP requests

  // Notes endpoints need the login token in the header
  static Future<Options> _authOptions() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");

    return Options(headers: {"Authorization": "Bearer $token"});
  }

  static Future<NotesModel> getData() async {
    try {
      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Notes",
        options: await _authOptions(),
      );

      return NotesModel.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception("Failed to fetch data: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }

  static Future<void> addItem({
    required String title,
    required String description,
  }) async {
    try {
      await dio.post(
        "https://notesapiapp.runasp.net/api/Notes",
        data: {"title": title, "description": description},
        options: await _authOptions(),
      );
    } on DioException catch (dioError) {
      throw Exception("Failed to add note: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }

  static Future<void> deleteItem({required int id}) async {
    try {
      await dio.delete(
        "https://notesapiapp.runasp.net/api/Notes/$id",
        options: await _authOptions(),
      );
    } on DioException catch (dioError) {
      throw Exception("Failed to delete note: ${dioError.message}");
    } catch (error) {
      throw Exception("An unexpected error occurred: ${error.toString()}");
    }
  }
}
