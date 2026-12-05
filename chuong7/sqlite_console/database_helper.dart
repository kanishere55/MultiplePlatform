import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class DatabaseHelper {
  //Chặn constructor
  DatabaseHelper._init();
  //Phải tự khởi tạo cho người dùng
  static DatabaseHelper instance = DatabaseHelper._init();

  Database? _database;

  Future<Database> get database async {
    if (_database == null) {
      _database = await _initDB();
    }
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), "store.db");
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
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(sql);
      },
    );
  }
}
