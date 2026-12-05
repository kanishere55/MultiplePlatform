import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'category.dart';
import 'category_repository.dart';

void main() async {
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;

  for (Category item in await CategoryRepository.getCategories()) {
    print('Id: ${item.id}, Name: ${item.name}');
  }
}
