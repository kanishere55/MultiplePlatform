--Tạo cơ sở dữ liệu nếu chưa có
IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'Store')
    CREATE DATABASE Store;
GO
USE Store;
GO
--Xóa các bảng cũ nếu đã có (để chạy lại script nhiều lần)
DROP TABLE IF EXISTS Member;
DROP TABLE IF EXISTS Category;
GO
CREATE TABLE Category(
    CategoryId SMALLINT NOT NULL PRIMARY KEY IDENTITY(1, 1),
    CategoryName NVARCHAR(128) NOT NULL,
    Description NVARCHAR(1024) NOT NULL
);
GO
INSERT INTO Category (CategoryName, Description) VALUES
    (N'Laptop', N'Máy tính xách tay'),
    (N'Mouse', N'Chuột máy tính'),
    (N'Keyboard', N'Bàn phím máy tính');
GO
--Bảng Member lưu tài khoản đăng nhập
CREATE TABLE Member(
    MemberId VARCHAR(32) NOT NULL PRIMARY KEY,
    Email VARCHAR(64) NOT NULL UNIQUE,
    Password VARCHAR(128) NOT NULL,
    FullName NVARCHAR(64) NOT NULL
);
GO
SELECT * FROM Category;
GO
