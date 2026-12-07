import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trial_a/models/note_model.dart';

class NoteService {
  static Dio dio = Dio();

  static Future<Note> getNotes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Notes",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      Note model = Note.fromJson(response.data);

      return model;
    } on DioException catch (dioError) {
      throw Exception(
        "(${dioError.response?.statusCode}): "
        "${dioError.response?.data ?? dioError.message}",
      );
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> addNote({
    required String title,
    required String description,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      await dio.post(
        "https://notesapiapp.runasp.net/api/Notes",
        data: {"title": title, "description": description},
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> deleteNote({required int id}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");
      await dio.delete(
        "https://notesapiapp.runasp.net/api/Notes/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}
