# Chương 7: Làm quen với SQLite trong Flutter

| Thư mục | Nội dung |
|---|---|
| [`sqlite_console`](sqlite_console) | Chương trình Dart chạy trong Terminal: tạo bảng, truy vấn, thêm, sửa, xóa, Singleton, Repository |
| [`category_app`](category_app) | Ứng dụng Flutter hiển thị, thêm, sửa, xóa Category bằng SQLite |
| [`bai_tap/student_console`](bai_tap/student_console) | Lời giải bài tập 1, 2, 3 |
| [`bai_tap/student_app`](bai_tap/student_app) | Lời giải bài tập 4 |

## Chạy chương trình trong Terminal

```
cd sqlite_console
dart pub get
dart run create_table.dart
dart run select_exp.dart
dart run insert_exp.dart
dart run update_exp.dart
dart run delete_exp.dart
dart run main.dart
```

Khi chạy `insert_exp.dart`, chương trình hỏi tên và mô tả: gõ `SSD`, Enter, rồi `Solid State Drive`, Enter. Dòng mới nhận mã 4, `update_exp.dart` và `delete_exp.dart` sửa, xóa dòng có mã 4.

Tệp `store.db` được tạo trong thư mục `.dart_tool/sqflite_common_ffi/databases`. Muốn chạy lại từ đầu thì xóa tệp này.

## Chạy ứng dụng Flutter

Ứng dụng dùng thư viện `sqflite`, chạy trên máy ảo Android.

```
cd category_app
flutter pub get
flutter run
```

## Bài tập

```
cd bai_tap/student_console
dart pub get
dart run create_table.dart
dart run insert_student.dart
dart run update_student.dart
dart run delete_student.dart
dart run main.dart
```

Bài tập 4 là ứng dụng Flutter `bai_tap/student_app`, chạy giống `category_app`.

Hướng dẫn giải chi tiết: [`docs/hd-giai-bt/Chuong7_Huong_dan_giai_bai_tap.docx`](../docs/hd-giai-bt/Chuong7_Huong_dan_giai_bai_tap.docx)
