import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  //Multi-line
  String sql = """
    CREATE TABLE Student(
      studentId INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
      fullName TEXT NOT NULL,
      className TEXT NOT NULL
    );
    INSERT INTO Student (fullName, className) VALUES
      ('Nguyễn Văn An', 'CNPM1'),
      ('Trần Thị Bình', 'CNPM1'),
      ('Lê Văn Cường', 'CNPM2');
  """;
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "school.db");
  Database db = await openDatabase(
    path,
    version: 1,
    onCreate: (db, version) async {
      await db.execute(sql);
    },
  );

  List<Map<String, Object?>> list = await db.rawQuery('SELECT * FROM Student');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['studentId']}, ${item['fullName']}, ${item['className']}');
  }
}
