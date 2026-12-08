import 'package:path/path.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  String path = join(await getDatabasesPath(), "store.db");
  Database db = await openDatabase(path);

  //Trùng thì không thêm
  //Cách 1: viết câu SQL
  // int ret = await db.rawInsert(
  //   'INSERT OR IGNORE INTO Product (productName, price, categoryId) '
  //   'VALUES (?, ?, ?)',
  //   ['Logitech M331', 350000, 2],
  // );
  //Cách 2: dùng hàm insert
  int ret = await db.insert('Product', {
    'productName': 'Logitech M331',
    'price': 350000,
    'categoryId': 2,
  }, conflictAlgorithm: ConflictAlgorithm.ignore);
  if (ret == 0) {
    print('Logitech M331 already exists, not inserted');
  } else {
    print('Insert success, id = $ret');
  }

  //Trùng thì cập nhật: sản phẩm đã có thì cộng thêm số lượng
  String sql = """
    INSERT INTO Product (productName, price, quantity, categoryId)
    VALUES (?, ?, ?, ?)
    ON CONFLICT(productName) DO UPDATE
    SET quantity = Product.quantity + excluded.quantity
  """;
  await db.rawInsert(sql, ['Logitech M331', 350000, 5, 2]);
  await db.rawInsert(sql, ['Akko 3068B', 1290000, 3, 3]);

  List<Map<String, Object?>> list = await db.query('Product');
  for (Map<String, Object?> item in list) {
    print('${item['productName']}, quantity: ${item['quantity']}');
  }
}
