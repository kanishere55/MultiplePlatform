import 'dart:convert';

import 'package:category_api_app/login_response.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class MemberRepository {
  static Future<LoginResponse?> login(String email, String password) async {
    String url = '${dotenv.env['API_URL']}/api/auth/login';
    var response = await http.post(
      Uri.parse(url),
      headers: {'content-type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return LoginResponse.fromMap(jsonDecode(response.body));
    }
    return null;
  }
}
