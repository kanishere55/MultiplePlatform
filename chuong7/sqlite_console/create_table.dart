import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  //Multi-line
  String sql = """
    CREATE TABLE Category(
      categoryId INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
      categoryName TEXT NOT NULL,
      description TEXT NOT NULL
    );
    INSERT INTO Category (categoryName, description) VALUES
      ('Laptop', 'Máy tính xách tay'),
      ('Mouse', 'Chuột máy tính'),
      ('Keyboard', 'Bàn phím máy tính');
  """;
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(
    path,
    version: 1,
    onCreate: (db, version) async {
      await db.execute(sql);
    },
  );

  List<Map<String, Object?>> list = await db.rawQuery('SELECT * FROM Category');
  for (Map<String, Object?> item in list) {
    print('Id: ${item['categoryId']}, name: ${item['categoryName']}');
  }
}
