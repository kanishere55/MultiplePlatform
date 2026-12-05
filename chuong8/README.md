# Chương 8: Làm việc với RESTful API trong Flutter

| Thư mục | Nội dung |
|---|---|
| [`Store.sql`](Store.sql) | Script tạo cơ sở dữ liệu Store và bảng Category trên SQL Server |
| [`WebApi`](WebApi) | Web API ASP.NET Core dùng Dapper, có các API GET, POST, PUT, DELETE cho Category |
| [`rest_api_console`](rest_api_console) | Chương trình Dart gọi API trong Terminal |
| [`category_api_app`](category_api_app) | Ứng dụng Flutter hiển thị, thêm, sửa, xóa Category qua API |
| [`jwt`](jwt) | Mục 8.7: Web API và ứng dụng Flutter có thêm đăng nhập bằng JWT Bearer |
| [`bai_tap/WebApi`](bai_tap/WebApi) | Lời giải bài tập 2: thêm API tìm kiếm `GET api/category/search/{keyword}` |
| [`bai_tap/search_console`](bai_tap/search_console) | Lời giải bài tập 3 |
| [`bai_tap/category_api_app`](bai_tap/category_api_app) | Lời giải bài tập 4 |

## 1. Tạo cơ sở dữ liệu

Chạy tệp `Store.sql` trên SQL Server (bằng extension SQL Server trong VS Code, SQL Server Management Studio hoặc `sqlcmd`).

Chuỗi kết nối nằm trong `WebApi/appsettings.json`:

```
Server=.\SQLEXPRESS;Database=Store;Trusted_Connection=true;TrustServerCertificate=true;
```

Nếu SQL Server trên máy có tên khác thì sửa lại phần `Server`.

## 2. Chạy Web API

```
cd WebApi
dotnet watch run
```

API chạy tại `http://localhost:5228`, ví dụ `GET http://localhost:5228/api/category`.

## 3. Gọi API từ chương trình Dart

```
cd rest_api_console
dart pub get
dart run main.dart
dart run put_delete_exp.dart
```

## 4. Chạy ứng dụng Flutter

Tệp `.env` dùng địa chỉ `http://10.0.2.2:5228` để máy ảo Android gọi được API trên máy tính.

```
cd category_api_app
flutter pub get
flutter run
```

## 5. Bảo vệ API bằng JWT Bearer

Thư mục [`jwt`](jwt) chứa bản có đăng nhập của `WebApi` và `category_api_app`: xem danh sách không cần đăng nhập, còn thêm, sửa, xóa phải gửi kèm token. Cách chạy nằm trong [`jwt/README.md`](jwt/README.md).

## Bài tập

Bài tập 1 dùng Postman gửi request đến `WebApi`. Các bài tập 2, 3, 4 dùng project `bai_tap/WebApi` (có thêm API tìm kiếm), chạy thay cho `WebApi`:

```
cd bai_tap/WebApi
dotnet watch run
```

```
cd bai_tap/search_console
dart pub get
dart run main.dart
```

Hướng dẫn giải chi tiết: [`docs/hd-giai-bt/Chuong8_Huong_dan_giai_bai_tap.docx`](../docs/hd-giai-bt/Chuong8_Huong_dan_giai_bai_tap.docx)
