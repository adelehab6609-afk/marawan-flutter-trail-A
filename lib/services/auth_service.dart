import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trial_a/models/auth_model.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<Auth> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/register",
        data: {
          "name": name,
          "phone": phone,
          "email": email,
          "password": password,
        },
      );

      return Auth.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<Auth> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://notesapiapp.runasp.net/api/Auth/login",
        data: {"email": email, "password": password},
      );

      Auth model = Auth.fromJson(response.data);

      if (model.status) {
        final token = model.data?["token"];
        if (token is! String || token.isEmpty) {
          throw Exception("Error");
        }

        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", token);
      }

      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}
