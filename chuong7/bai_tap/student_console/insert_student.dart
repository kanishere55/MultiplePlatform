import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "school.db");
  Database db = await openDatabase(path);

  //Cách 1: viết câu SQL
  int ret = await db.rawInsert(
    'INSERT INTO Student (fullName, className) VALUES (?, ?)',
    ['Phạm Thị Dung', 'CNPM2'],
  );
  print('rawInsert success, id = $ret');
  await printStudents(db);

  //Cách 2: dùng hàm insert
  ret = await db.insert('Student', {
    'fullName': 'Hoàng Văn Em',
    'className': 'CNPM3',
  });
  print('insert success, id = $ret');
  await printStudents(db);
}

Future<void> printStudents(Database db) async {
  List<Map<String, Object?>> list = await db.query('Student');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['studentId']}, ${item['fullName']}, ${item['className']}');
  }
}
