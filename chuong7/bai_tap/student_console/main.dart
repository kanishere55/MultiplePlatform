import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'student.dart';
import 'student_repository.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  await printStudents();

  int id = await StudentRepository.add(
    Student(id: 0, fullName: 'Võ Thị Giang', className: 'CNPM1'),
  );
  print('Insert success, id = $id');
  await printStudents();

  int ret = await StudentRepository.edit(
    Student(id: id, fullName: 'Võ Thị Giang', className: 'CNPM2'),
  );
  print('Update success $ret rows');
  await printStudents();

  ret = await StudentRepository.delete(id);
  print('Delete success $ret rows');
  await printStudents();
}

Future<void> printStudents() async {
  for (Student item in await StudentRepository.getStudents()) {
    print('Id: ${item.id}, ${item.fullName}, ${item.className}');
  }
}
