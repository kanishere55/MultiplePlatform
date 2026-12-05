import 'dart:io';

import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'category.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(path);

  //Nhập tên và mô tả từ bàn phím
  stdout.write('Enter name: ');
  String name = stdin.readLineSync()!;
  stdout.write('Enter description: ');
  String description = stdin.readLineSync()!;

  Category category = Category(id: 0, name: name, description: description);

  //Cách 1: viết câu SQL
  // String sqlInsert =
  //     'INSERT INTO Category (categoryName, description) VALUES (?, ?)';
  // int ret = await db.rawInsert(sqlInsert, [
  //   category.name,
  //   category.description,
  // ]);
  //Cách 2: dùng hàm insert
  int ret = await db.insert('Category', {
    'categoryName': category.name,
    'description': category.description,
  });
  print('Insert success, id = $ret');

  List<Map<String, Object?>> list = await db.query('Category');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['categoryId']}, ${item['categoryName']}');
  }
}
