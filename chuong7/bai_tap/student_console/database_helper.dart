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
    String path = join(await getDatabasesPath(), "school.db");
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
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(sql);
      },
    );
  }
}
