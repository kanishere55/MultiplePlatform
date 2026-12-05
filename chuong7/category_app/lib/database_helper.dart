import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  //Chặn constructor
  DatabaseHelper._init();
  //Phải tự khởi tạo cho người dùng
  static DatabaseHelper instance = DatabaseHelper._init();

  Database? _database;

  Future<Database> get database async {
    _database ??= await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), "store.db");
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) => _createDB(db),
    );
  }

  Future<void> _createDB(Database db) async {
    await db.execute("""
      CREATE TABLE Category(
        categoryId INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
        categoryName TEXT NOT NULL,
        description TEXT NOT NULL
      );
    """);
    await db.execute("""
      INSERT INTO Category (categoryName, description) VALUES
        ('Laptop', 'Máy tính xách tay'),
        ('Mouse', 'Chuột máy tính'),
        ('Keyboard', 'Bàn phím máy tính');
    """);
  }
}
