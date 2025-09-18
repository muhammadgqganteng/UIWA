import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/user_model.dart';

class UserService {
  static const String url = 'https://reqres.in/api/users?page=2';

  Future<List<UserModel>> fetchUser() async {
    final response = await http.get(
      Uri.parse(url),
      headers: {
        "x-api-key": "reqres-free-v1",
      },
    );

    if (response.statusCode == 200) {
      final List data = json.decode(response.body)['data'];
      return data.map((json) => UserModel.fromJson(json)).toList();
    } else {
      throw Exception("Failed to fetch users, status: ${response.statusCode}");
    }
  }
}
