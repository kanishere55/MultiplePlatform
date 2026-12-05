# Lập trình đa nền tảng: SQLite và RESTful API trong Flutter

Mã nguồn đi kèm đề cương môn Lập trình đa nền tảng, gồm hai chương:

| Chương | Nội dung | Mã nguồn | Tài liệu |
|:---:|---|---|---|
| 7 | Làm quen với SQLite trong Flutter | [`chuong7`](chuong7) | [Đề cương](docs/de-cuong/Chuong7_SQLite_trong_Flutter.docx), [Hướng dẫn giải bài tập](docs/hd-giai-bt/Chuong7_Huong_dan_giai_bai_tap.docx) |
| 8 | Làm việc với RESTful API trong Flutter | [`chuong8`](chuong8) | [Đề cương](docs/de-cuong/Chuong8_RESTful_API_trong_Flutter.docx), [Hướng dẫn giải bài tập](docs/hd-giai-bt/Chuong8_Huong_dan_giai_bai_tap.docx) |

## Công nghệ sử dụng

- Flutter, Dart: `sqflite`, `sqflite_common_ffi`, `path`, `http`, `flutter_dotenv`, `flutter_secure_storage`
- ASP.NET Core Web API, Dapper, JWT Bearer
- SQL Server Express
- Postman

## Cấu trúc thư mục

```
.
├── docs/
│   ├── de-cuong/              Đề cương Chương 7, Chương 8 (Word)
│   └── hd-giai-bt/            Hướng dẫn giải bài tập (Word)
├── chuong7/
│   ├── sqlite_console/        Dart chạy trong Terminal
│   ├── category_app/          Ứng dụng Flutter dùng SQLite
│   └── bai_tap/               Lời giải bài tập Chương 7
└── chuong8/
    ├── Store.sql              Script tạo cơ sở dữ liệu
    ├── WebApi/                Web API ASP.NET Core
    ├── rest_api_console/      Dart gọi API trong Terminal
    ├── category_api_app/      Ứng dụng Flutter gọi API
    ├── jwt/                   Web API và ứng dụng Flutter có đăng nhập (JWT Bearer)
    └── bai_tap/               Lời giải bài tập Chương 8
```

## Yêu cầu cài đặt

- Flutter SDK (Dart 3.12 trở lên)
- .NET SDK 10
- SQL Server Express
- Android Studio và máy ảo Android
- Postman

## Cách chạy

Hướng dẫn chạy từng project nằm trong [`chuong7/README.md`](chuong7/README.md) và [`chuong8/README.md`](chuong8/README.md).

## Thực hiện

Nguyễn Thành Can, lớp 12_DH_CNPM1
