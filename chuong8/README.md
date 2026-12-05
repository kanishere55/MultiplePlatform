# Chương 8: Làm việc với RESTful API trong Flutter

Mã nguồn trong thư mục này là bản cuối của chương, đã làm xong mục 8.7 (đăng nhập bằng JWT Bearer). Trong đề cương, các mục 8.3 đến 8.6 xây dựng API và ứng dụng chưa có đăng nhập, sau đó mục 8.7 bổ sung đăng nhập vào chính hai project `WebApi` và `category_api_app`.

| Thư mục | Nội dung |
|---|---|
| [`Store.sql`](Store.sql) | Script tạo cơ sở dữ liệu Store với bảng Category và bảng Member trên SQL Server |
| [`WebApi`](WebApi) | Web API ASP.NET Core dùng Dapper: các API GET, POST, PUT, DELETE cho Category và API đăng ký, đăng nhập; thêm, sửa, xóa Category cần token |
| [`rest_api_console`](rest_api_console) | Chương trình Dart gọi API trong Terminal (mục 8.5) |
| [`category_api_app`](category_api_app) | Ứng dụng Flutter hiển thị, thêm, sửa, xóa Category qua API, có trang đăng nhập |
| [`bai_tap/WebApi`](bai_tap/WebApi) | Lời giải bài tập 2: thêm API tìm kiếm `GET api/category/search/{keyword}` |
| [`bai_tap/search_console`](bai_tap/search_console) | Lời giải bài tập 3 |
| [`bai_tap/category_api_app`](bai_tap/category_api_app) | Lời giải bài tập 4 |

## 1. Tạo cơ sở dữ liệu

Chạy tệp `Store.sql` trên SQL Server (bằng extension SQL Server trong VS Code, SQL Server Management Studio hoặc `sqlcmd`). Script tạo cơ sở dữ liệu Store nếu chưa có, sau đó tạo lại hai bảng Category và Member nên chạy lại nhiều lần vẫn được.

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

API chạy tại `http://localhost:5228`, ví dụ `GET http://localhost:5228/api/category`. Xem danh sách không cần đăng nhập, còn thêm, sửa, xóa phải gửi kèm token trong header `Authorization` (Bearer Token), nếu không API trả về mã 401.

Tạo một tài khoản bằng Postman: gửi `POST http://localhost:5228/api/auth/register` với Body dạng JSON:

```json
{
    "email": "an@gmail.com",
    "password": "123456",
    "fullName": "Nguyễn Văn An"
}
```

Đăng nhập bằng `POST http://localhost:5228/api/auth/login` với `email` và `password` để nhận token.

## 3. Gọi API từ chương trình Dart

```
cd rest_api_console
dart pub get
dart run main.dart
dart run put_delete_exp.dart
```

Chương trình này viết ở mục 8.5, lúc API chưa có đăng nhập, nên không gửi token. Khi chạy với `WebApi` bản cuối, lệnh lấy danh sách vẫn chạy bình thường còn các lệnh thêm, sửa, xóa nhận mã 401.

## 4. Chạy ứng dụng Flutter

Tệp `.env` dùng địa chỉ `http://10.0.2.2:5228` để máy ảo Android gọi được API trên máy tính.

```
cd category_api_app
flutter pub get
flutter run
```

Xem danh sách không cần đăng nhập. Trước khi thêm, sửa, xóa, bấm nút menu ở góc trên bên phải, chọn Login và đăng nhập bằng tài khoản đã tạo ở bước 2; đăng nhập xong menu hiện nút Logout.

## Thư viện dùng cho phần đăng nhập

- Web API: `Microsoft.AspNetCore.Authentication.JwtBearer` (bản 10.x, ứng với .NET 10), `BCrypt.Net-Next`
- Flutter: `flutter_secure_storage`

## Bài tập

Bài tập 1 dùng Postman gửi request đến `WebApi`, các request thêm, sửa, xóa cần gửi kèm token như bước 2. Các bài tập 2, 3, 4 dùng project `bai_tap/WebApi` (là `WebApi` có thêm API tìm kiếm), chạy thay cho `WebApi` vì hai project dùng chung cổng 5228:

```
cd bai_tap/WebApi
dotnet watch run
```

```
cd bai_tap/search_console
dart pub get
dart run main.dart
```

```
cd bai_tap/category_api_app
flutter pub get
flutter run
```

Hướng dẫn giải chi tiết: [`docs/hd-giai-bt/Chuong8_Huong_dan_giai_bai_tap.docx`](../docs/hd-giai-bt/Chuong8_Huong_dan_giai_bai_tap.docx)
