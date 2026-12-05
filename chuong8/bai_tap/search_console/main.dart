import 'dart:convert';

import 'package:http/http.dart' as http;

import 'category.dart';

Future<void> main() async {
  String apiUrl = "http://localhost:5228/api/category";
  String keyword = 'e';

  var response = await http.get(
    Uri.parse('$apiUrl/search/$keyword'),
    headers: {'content-type': 'application/json'},
  );
  if (response.statusCode == 200) {
    List<dynamic> data = jsonDecode(response.body);
    List<Category> categories = data.map((p) => Category.fromJson(p)).toList();
    print("Keyword '$keyword': ${categories.length} categories");
    for (Category item in categories) {
      print(
        'Id: ${item.id}, name: ${item.name}, description: ${item.description}',
      );
    }
  } else {
    print(response.statusCode);
  }
}
