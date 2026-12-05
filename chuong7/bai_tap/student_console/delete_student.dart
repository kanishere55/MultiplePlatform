import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "school.db");
  Database db = await openDatabase(path);

  //Cách 1: viết câu SQL
  int ret = await db.rawDelete(
    'DELETE FROM Student WHERE studentId = ?',
    [4],
  );
  print('rawDelete success $ret rows');
  await printStudents(db);

  //Cách 2: dùng hàm delete
  ret = await db.delete('Student', where: 'studentId = ?', whereArgs: [5]);
  print('delete success $ret rows');
  await printStudents(db);
}

Future<void> printStudents(Database db) async {
  List<Map<String, Object?>> list = await db.query('Student');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['studentId']}, ${item['fullName']}, ${item['className']}');
  }
}
