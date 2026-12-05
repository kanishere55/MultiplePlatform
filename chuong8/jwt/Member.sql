USE Store;
GO
--Xóa bảng cũ nếu đã có (để chạy lại script nhiều lần)
IF OBJECT_ID(N'Member') IS NOT NULL DROP TABLE Member;
GO
CREATE TABLE Member(
    MemberId VARCHAR(32) NOT NULL PRIMARY KEY,
    Email VARCHAR(64) NOT NULL UNIQUE,
    Password VARCHAR(128) NOT NULL,
    FullName NVARCHAR(64) NOT NULL
);
GO
