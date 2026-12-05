import 'dart:convert';

import 'package:http/http.dart' as http;

import 'category.dart';

Future<void> main() async {
  String apiUrl = "http://localhost:5228/api/category";

  Category obj = Category(id: 0, name: 'SSD', description: 'Ổ cứng thể rắn');

  var response = await http.post(
    Uri.parse(apiUrl),
    headers: {'content-type': 'application/json'},
    body: jsonEncode(obj.toMap()),
  );
  if (response.statusCode == 200) {
    int ret = int.parse(response.body);
    print("Insert success $ret rows");
  } else {
    print(response.statusCode);
  }

  response = await http.get(
    Uri.parse(apiUrl),
    headers: {'content-type': 'application/json'},
  );
  if (response.statusCode == 200) {
    List<dynamic> data = jsonDecode(response.body);
    List<Category> categories = data.map((p) => Category.fromJson(p)).toList();
    for (Category item in categories) {
      print(
        'Id: ${item.id}, name: ${item.name}, description: ${item.description}',
      );
    }
  }
}
