# Bảo vệ API bằng JWT Bearer (mục 8.7)

Thư mục này là bản sao của `WebApi` và `category_api_app`, có thêm phần đăng nhập:

| Thư mục | Nội dung |
|---|---|
| [`Member.sql`](Member.sql) | Script tạo bảng Member trong cơ sở dữ liệu Store |
| [`WebApi`](WebApi) | Web API có thêm `POST api/auth/register`, `POST api/auth/login`; các API thêm, sửa, xóa Category cần token |
| [`category_api_app`](category_api_app) | Ứng dụng Flutter có trang Login, lưu token và gửi token khi thêm, sửa, xóa |

## Cách chạy

1. Tạo cơ sở dữ liệu Store bằng `Store.sql` ở thư mục `chuong8` (nếu chưa có), sau đó chạy `Member.sql`.
2. Chạy Web API (dừng project `WebApi` ở thư mục ngoài nếu đang chạy vì hai project dùng chung cổng 5228):

```
cd WebApi
dotnet watch run
```

3. Tạo một tài khoản bằng Postman: gửi `POST http://localhost:5228/api/auth/register` với Body dạng JSON:

```json
{
    "email": "an@gmail.com",
    "password": "123456",
    "fullName": "Nguyễn Văn An"
}
```

4. Chạy ứng dụng Flutter trên máy ảo Android, bấm nút đăng nhập ở góc trên bên phải và đăng nhập bằng tài khoản vừa tạo:

```
cd category_api_app
flutter pub get
flutter run
```

## Thư viện dùng thêm

- Web API: `Microsoft.AspNetCore.Authentication.JwtBearer`, `BCrypt.Net-Next`
- Flutter: `flutter_secure_storage`
