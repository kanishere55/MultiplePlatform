import 'package:sqflite/sqflite.dart';
import 'package:student_app/database_helper.dart';
import 'package:student_app/student.dart';

class StudentRepository {
  //static
  static Future<List<Student>> getStudents() async {
    Database db = await DatabaseHelper.instance.database;
    List<Map<String, Object?>> data = await db.query('Student');
    return data.map(Student.fromMap).toList();
  }

  static Future<int> add(Student obj) async {
    Database db = await DatabaseHelper.instance.database;
    return await db.insert('Student', {
      'fullName': obj.fullName,
      'className': obj.className,
    });
  }

  static Future<int> edit(Student obj) async {
    Database db = await DatabaseHelper.instance.database;
    return await db.update(
      'Student',
      {'fullName': obj.fullName, 'className': obj.className},
      where: 'studentId = ?',
      whereArgs: [obj.id],
    );
  }

  static Future<int> delete(int id) async {
    Database db = await DatabaseHelper.instance.database;
    return await db.delete('Student', where: 'studentId = ?', whereArgs: [id]);
  }
}
