import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(path);

  int id = 4;
  //Cách 1: viết câu SQL
  // int ret = await db.rawDelete('DELETE FROM Category WHERE categoryId = ?', [id]);
  //Cách 2: dùng hàm delete
  int ret = await db.delete('Category', where: 'categoryId = ?', whereArgs: [id]);
  print('Delete success $ret rows');

  List<Map<String, Object?>> list = await db.query('Category');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['categoryId']}, ${item['categoryName']}');
  }
}
