import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'category.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(path);

  //Cách 1: viết câu SQL
  //List<Map<String, Object?>> list = await db.rawQuery('SELECT * FROM Category');
  //Cách 2: dùng hàm query
  List<Map<String, Object?>> list = await db.query('Category');
  List<Category> categories = list.map((p) => Category.fromMap(p)).toList();
  for (Category item in categories) {
    print('Id: ${item.id}, Name: ${item.name}, Description: ${item.description}');
  }

  //Lọc theo điều kiện
  list = await db.query('Category', where: 'categoryId = ?', whereArgs: [2]);
  print(list);

  //Tìm theo tên và sắp xếp
  list = await db.rawQuery(
    'SELECT * FROM Category WHERE categoryName LIKE ? ORDER BY categoryName',
    ['%o%'],
  );
  for (Map<String, Object?> item in list) {
    print(item['categoryName']);
  }
}
