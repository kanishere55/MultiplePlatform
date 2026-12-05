import 'dart:convert';

import 'package:category_api_app/category.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class CategoryRepository {
  static Future<List<Category>> getCategories() async {
    String url = '${dotenv.env['API_URL']}/api/category';
    var response = await http.get(
      Uri.parse(url),
      headers: {'content-type': 'application/json'},
    );
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((p) => Category.fromMap(p)).toList();
    }
    throw Exception('Not found data ${response.statusCode}');
  }

  //Thêm, sửa, xóa cần đăng nhập nên gửi kèm token
  static Future<int> add(Category obj, String token) async {
    String url = '${dotenv.env['API_URL']}/api/category';
    var response = await http.post(
      Uri.parse(url),
      headers: {
        'content-type': 'application/json',
        'authorization': 'Bearer $token',
      },
      body: jsonEncode(obj.toMap()),
    );
    if (response.statusCode == 200) {
      return int.parse(response.body);
    }
    throw Exception('Insert failed ${response.statusCode}');
  }

  static Future<int> edit(Category obj, String token) async {
    String url = '${dotenv.env['API_URL']}/api/category';
    var response = await http.put(
      Uri.parse(url),
      headers: {
        'content-type': 'application/json',
        'authorization': 'Bearer $token',
      },
      body: jsonEncode(obj.toMap()),
    );
    if (response.statusCode == 200) {
      return int.parse(response.body);
    }
    throw Exception('Update failed ${response.statusCode}');
  }

  static Future<int> delete(int id, String token) async {
    String url = '${dotenv.env['API_URL']}/api/category/$id';
    var response = await http.delete(
      Uri.parse(url),
      headers: {
        'content-type': 'application/json',
        'authorization': 'Bearer $token',
      },
    );
    if (response.statusCode == 200) {
      return int.parse(response.body);
    }
    throw Exception('Delete failed ${response.statusCode}');
  }

  static Future<List<Category>> search(String keyword) async {
    String url = '${dotenv.env['API_URL']}/api/category/search/$keyword';
    var response = await http.get(
      Uri.parse(url),
      headers: {'content-type': 'application/json'},
    );
    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      return data.map((p) => Category.fromMap(p)).toList();
    }
    throw Exception('Not found data ${response.statusCode}');
  }
}
