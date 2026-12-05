import 'dart:convert';

import 'package:http/http.dart' as http;

import 'category.dart';

Future<void> main() async {
  String apiUrl = "http://localhost:5228/api/category";

  Category obj = Category(
    id: 4,
    name: 'SSD NVMe',
    description: 'Ổ cứng SSD chuẩn NVMe',
  );

  var response = await http.put(
    Uri.parse(apiUrl),
    headers: {'content-type': 'application/json'},
    body: jsonEncode(obj.toMap()),
  );
  if (response.statusCode == 200) {
    int ret = int.parse(response.body);
    print("Update success $ret rows");
  } else {
    print(response.statusCode);
  }

  response = await http.delete(
    Uri.parse('$apiUrl/4'),
    headers: {'content-type': 'application/json'},
  );
  if (response.statusCode == 200) {
    int ret = int.parse(response.body);
    print("Delete success $ret rows");
  } else {
    print(response.statusCode);
  }
}
