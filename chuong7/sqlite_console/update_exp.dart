import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'category.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(path);

  Category category = Category(
    id: 4,
    name: 'SSD NVMe',
    description: 'Ổ cứng SSD chuẩn NVMe',
  );

  //Cách 1: viết câu SQL
  // String sqlUpdate =
  //     'UPDATE Category SET categoryName = ?, description = ? WHERE categoryId = ?';
  // int ret = await db.rawUpdate(sqlUpdate, [
  //   category.name,
  //   category.description,
  //   category.id,
  // ]);
  //Cách 2: dùng hàm update
  int ret = await db.update(
    'Category',
    {'categoryName': category.name, 'description': category.description},
    where: 'categoryId = ?',
    whereArgs: [category.id],
  );
  print('Update success $ret rows');

  List<Map<String, Object?>> list = await db.query('Category');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['categoryId']}, ${item['categoryName']}');
  }
}
