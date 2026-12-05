import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "school.db");
  Database db = await openDatabase(path);

  //Cách 1: viết câu SQL
  int ret = await db.rawUpdate(
    'UPDATE Student SET className = ? WHERE studentId = ?',
    ['CNPM3', 1],
  );
  print('rawUpdate success $ret rows');
  await printStudents(db);

  //Cách 2: dùng hàm update
  ret = await db.update(
    'Student',
    {'className': 'CNPM3'},
    where: 'studentId = ?',
    whereArgs: [2],
  );
  print('update success $ret rows');
  await printStudents(db);
}

Future<void> printStudents(Database db) async {
  List<Map<String, Object?>> list = await db.query('Student');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['studentId']}, ${item['fullName']}, ${item['className']}');
  }
}
