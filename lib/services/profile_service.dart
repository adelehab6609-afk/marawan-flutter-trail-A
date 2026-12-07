import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trial_a/models/profile_model.dart';

class ProfileService {
  static Dio dio = Dio();

  static Future<ProfileModel> getdata() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("token");

      Response response = await dio.get(
        "https://notesapiapp.runasp.net/api/Profile",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      ProfileModel model = ProfileModel.fromJson(response.data);

      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}
