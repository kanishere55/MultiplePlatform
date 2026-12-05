USE master;
GO
--Xóa CSDL cũ nếu đã có (để chạy lại script nhiều lần)
IF DB_ID(N'Store') IS NOT NULL DROP DATABASE Store;
GO
CREATE DATABASE Store;
GO
USE Store;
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
SELECT * FROM Category;
GO
