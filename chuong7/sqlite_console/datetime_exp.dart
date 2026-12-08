import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(path);

  //Tạo bảng Product nếu chưa có, cột createdDate do SQLite tự điền
  String sql = """
    CREATE TABLE IF NOT EXISTS Product(
      productId INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
      productName TEXT NOT NULL UNIQUE,
      price REAL NOT NULL,
      quantity INTEGER NOT NULL DEFAULT 1,
      createdDate TEXT DEFAULT CURRENT_TIMESTAMP,
      categoryId INTEGER NOT NULL,
      FOREIGN KEY (categoryId) REFERENCES Category(categoryId)
    );
  """;
  await db.execute(sql);

  //Bảng chưa có dữ liệu thì thêm hai sản phẩm, không truyền createdDate
  List<Map<String, Object?>> list = await db.query('Product');
  if (list.isEmpty) {
    await db.execute("""
      INSERT INTO Product (productName, price, categoryId) VALUES
        ('Dell Inspiron 15', 15990000, 1),
        ('Logitech M331', 350000, 2);
    """);
    list = await db.query('Product');
  }

  for (Map<String, Object?> item in list) {
    //SQLite lưu ngày giờ dạng chuỗi, theo giờ UTC
    String text = item['createdDate'] as String;
    //Dart đổi chuỗi thành DateTime: thêm Z để báo là giờ UTC,
    //hàm toLocal đổi sang giờ của máy (giờ Việt Nam)
    DateTime date = DateTime.parse('${text}Z').toLocal();
    print('${item['productName']}');
    print('  SQLite (TEXT): $text');
    print('  Dart (DateTime): $date');
    print('  Date: ${date.day}/${date.month}/${date.year}');
  }
}
