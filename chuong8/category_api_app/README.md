# category_api_app

Ứng dụng Flutter hiển thị, thêm, sửa, xóa Category thông qua Web API. Xem danh sách không cần đăng nhập, còn thêm, sửa, xóa cần đăng nhập: token nhận được khi đăng nhập được lưu bằng `flutter_secure_storage` và gửi kèm request trong header `Authorization`. Địa chỉ API khai báo trong tệp `.env`.

```
flutter pub get
flutter run
```
