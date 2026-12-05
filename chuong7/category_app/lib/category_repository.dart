import 'package:category_app/category.dart';
import 'package:category_app/database_helper.dart';
import 'package:sqflite/sqflite.dart';

class CategoryRepository {
  //static
  static Future<List<Category>> getCategories() async {
    Database db = await DatabaseHelper.instance.database;
    List<Map<String, Object?>> data = await db.query('Category');
    return data.map(Category.fromMap).toList();
  }

  static Future<int> add(Category obj) async {
    Database db = await DatabaseHelper.instance.database;
    return await db.insert('Category', {
      'categoryName': obj.name,
      'description': obj.description,
    });
  }

  static Future<int> edit(Category obj) async {
    Database db = await DatabaseHelper.instance.database;
    return await db.update(
      'Category',
      {'categoryName': obj.name, 'description': obj.description},
      where: 'categoryId = ?',
      whereArgs: [obj.id],
    );
  }

  static Future<int> delete(int id) async {
    Database db = await DatabaseHelper.instance.database;
    return await db.delete('Category', where: 'categoryId = ?', whereArgs: [id]);
  }
}
