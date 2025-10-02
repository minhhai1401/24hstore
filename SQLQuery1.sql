USE master;
GO

IF EXISTS (SELECT * FROM sysdatabases WHERE name = '24hstore')
    DROP DATABASE [24hstore];
GO

CREATE DATABASE [24hstore] 
ON 
(
    NAME = '24hstore',
    FILENAME = 'C:\Download\24hStoreKTPM\24hstore.mdf',
    SIZE = 10MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
)
LOG ON 
(
    NAME = '24hstore_log',
    FILENAME = 'C:\Download\24hStoreKTPM\24hstore_log.mdf',
    SIZE = 5MB,
    MAXSIZE = 25MB,
    FILEGROWTH = 5MB
);
GO

USE [24hstore];
GO

create table DanhMuc
(
idDanhmuc int identity primary key,
tendanhmuc nvarchar(30),
ParentID nvarchar(100) default NULL
)
go

create table ThuVienAnh
(
idthuvien int identity primary key,
img1 nvarchar(255),
img2 nvarchar(255),
img3 nvarchar(255)
)
go

INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Hamburger1.jpg',N'/Content/uploads/Hamburger2.jpg',N'/Content/uploads/hamburger3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Lays1.jpg',N'/Content/uploads/Lays2.jpg',N'/Content/uploads/Lays3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Banhmi1.jpg',N'/Content/uploads/Banhmi2.jpg',N'/Content/uploads/Banhmi3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Mitron1.jpg',N'/Content/uploads/Mitron2.jpg',N'/Content/uploads/Mitron3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Caffee1.png',N'/Content/uploads/Caffee2.png',N'/Content/uploads/Caffee3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Tra1.jpg',N'/Content/uploads/Tra2.jpg',N'/Content/uploads/Tra3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Nuocgiaikhat1.jpg',N'/Content/uploads/Nuocgiaikhat2.jpg',N'/Content/uploads/Nuocgiaikhat3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Sua1.jpg',N'/Content/uploads/Sua2.jpg',N'/Content/uploads/Sua3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Thitcahoi1.jpg',N'/Content/uploads/Thitcahoi2.jpg',N'/Content/uploads/Thitcahoi3.jpg');
go
INSERT INTO ThuVienAnh (img1, img2, img3)
VALUES (N'/Content/uploads/Banhbaodonglanh1.jpg',N'/Content/uploads/Banhbaodonglanh2.jpg',N'/Content/uploads/Banhbaodonglanh3.jpg');
go


create table SanPham
(
masp int identity(1,1) primary key,
idDanhmuc int references
DanhMuc(idDanhmuc),
idthuvien int references
ThuVienAnh(idthuvien),
tensp nvarchar(100) not null,
hinh nvarchar(255),
giaban decimal(18,0),
ngaycapnhat smalldatetime,
soluongton int,
mota nvarchar(MAX),
giamgia int,
giakhuyenmai decimal(18,0)
)
go

create table KhachHangRoles(
RoleID int,
RoleName varchar(30)
primary key(RoleID)
)
go

create table KhachHang(
makh int identity(1,1) primary key,
hoten nvarchar(50),
tendangnhap varchar(20),

matkhau nvarchar(255),
email varchar(50),
diachi nvarchar(100),
dienthoai varchar(15),
ngaysinh date,
RoleID int references KhachHangRoles(RoleID),
status int,
resetpasswordcode nvarchar(255)
)
go


create table DichVu(
	iddichvu int identity(1,1) primary key,
	hoten nvarchar(30),
	email nvarchar(30),
	sdt nvarchar(30),
	diachi nvarchar(30),
	trangthai nvarchar(30) NULL,
	tendichvu nvarchar(30),
	ngaydat datetime,
	makh int references
	KhachHang(makh)
)
go

create table DonHang(
madon int identity(1,1) primary key,
thanhtoan nvarchar(50),
giaohang nvarchar(255),
ngaydat date,
ngaygiao date,
makh int references KhachHang(makh)
)
go

create table ChiTietDonHang(
madon int references DonHang(madon),
masp int references SanPham(masp),
soluong int,
gia decimal(18,0),
tongsoluong int,
tonggia decimal(18,0),
status int,
primary key(madon,masp)
)
go

create table DanhGia(
	Id int identity(1,1) primary key,
	[Content] nvarchar(MAX),
	Rating float,
	Ngaycapnhap datetime,
	trangthai int default 0,
	id_sp int references SanPham(masp),
	id_kh int references KhachHang(makh)
)
go

create table LiveStream
(
idLiveStream int identity primary key,
noidunglive nvarchar(255),
hinh nvarchar(255),
link nvarchar(255)
)
go


INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Đồ ăn nhanh', NULL);

INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Đồ uống', NULL);

INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Đồ chiên', N'Đồ ăn nhanh');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Bánh Snack', N'Đồ ăn nhanh');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Bánh mì', N'Đồ ăn nhanh');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Mì trộn', N'Đồ ăn nhanh');

INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Caffee', N'Đồ uống');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Trà các loại', N'Đồ uống');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Nước giải khát', N'Đồ uống');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Sữa', N'Đồ uống');

INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Thực phẩm đông lạnh', NULL);
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Thịt và hải sản đông lạnh', N'Thực phẩm đông lạnh');
INSERT INTO DanhMuc (tendanhmuc, ParentID)
VALUES (N'Thực phẩm chế biến sẵn', N'Thực phẩm đông lạnh');

go


INSERT INTO KhachHangRoles(RoleID, RoleName)
VALUES (1, 'Admin');
go
INSERT INTO KhachHangRoles(RoleID, RoleName)
VALUES (2, 'User');
go
INSERT INTO KhachHangRoles(RoleID, RoleName)
VALUES (3, 'Staff');
go

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (3,
		1,
		   N'Hamburger thịt',
		   N'/Content/uploads/Hamburger1.jpg',
		   70000,
		   null,
		   10,
		   N'Hamburger thịt là một món ăn nhanh phổ biến, đặc trưng bởi sự kết hợp giữa bánh mì tròn và miếng thịt bò xay được nướng hoặc áp chảo.',
		   0,
		   70000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (4,
		2,
		   N'Bánh Snack Lays',
		   N'/Content/uploads/Lays1.jpg',
		   40000,
		   null,
		   20,
		   N'Bánh Lays là một loại snack khoai tây chiên nổi tiếng, được sản xuất bởi công ty PepsiCo dưới thương hiệu Lays',
		   0,
		   40000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (5,
		3,
		   N'Bánh mì thịt',
		   N'/Content/uploads/Banhmi1.jpg',
		   30000,
		   null,
		   15,
		   N'Bánh mì thịt là một món ăn đường phố nổi tiếng của Việt Nam, được xem như biểu tượng ẩm thực đặc trưng',
		   0,
		   30000)
GO


INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (6,
		4,
		   N'Mì trộn Indomie',
		   N'/Content/uploads/Mitron1.jpg',
		   16000,
		   null,
		   25,
		   N'Mì trộn Indomie là một món ăn nhanh rất phổ biến, đặc biệt ở Indonesia. Mì thường được chế biến từ bột mì tinh luyện, với các gia vị đặc trưng và nước sốt ngon miệng.',
		   0,
		   16000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (7,
		5,
		   N'Cà phê HighLands sữa đá',
		   N'/Content/uploads/Caffee2.png',
		   35000,
		   null,
		   17,
		   N'Cà phê sữa đá là một trong những thức uống đặc trưng của Việt Nam, nổi bật với hương vị đậm đà và sự kết hợp hoàn hảo giữa cà phê và sữa.',
		   0,
		   35000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (8,
		6,
		   N'Trà chanh',
		   N'/Content/uploads/Tra2.jpg',
		   20000,
		   null,
		   28,
		   N'Trà chanh là một thức uống phổ biến và refreshing, đặc biệt vào mùa hè. Món này thường được làm từ trà xanh hoặc trà đen, tùy theo sở thích.',
		   0,
		   20000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (9,
		7,
		   N'Nước giải khát C2',
		   N'/Content/uploads/Nuocgiaikhat1.jpg',
		   18000,
		   null,
		   30,
		   N'Nước giải khát C2 là một trong những thương hiệu nước giải khát nổi tiếng tại Việt Nam, nổi bật với hương vị trà xanh thanh mát.',
		   0,
		   18000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (10,
		8,
		   N'Sữa TH',
		   N'/Content/uploads/Sua1.jpg',
		   20000,
		   null,
		   36,
		   N'Sữa TH là một thương hiệu sữa nổi tiếng tại Việt Nam, được sản xuất bởi Công ty cổ phần TH True Milk',
		   0,
		   20000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (12,
		9,
		   N'Thịt cá hồi đông lạnh',
		   N'/Content/uploads/Thitcahoi1.jpg',
		   150000,
		   null,
		   22,
		   N'Thịt cá hồi đông lạnh là phần thịt của cá hồi được chế biến và bảo quản ở nhiệt độ thấp để duy trì độ tươi ngon và chất lượng dinh dưỡng.',
		   0,
		   150000)
GO

INSERT INTO [dbo].[SanPham]
           ([idDanhmuc]
	   ,[idthuvien]
           ,[tensp]
           ,[hinh]
           ,[giaban]
           ,[ngaycapnhat]
           ,[soluongton]
           ,[mota]
	   ,[giamgia]
	   ,[giakhuyenmai])
     VALUES
           (13,
		10,
		   N'Bánh bao đông lạnh',
		   N'/Content/uploads/Banhbaodonglanh1.jpg',
		   100000,
		   null,
		   32,
		   N'Bánh bao đông lạnh là loại bánh bao đã được hấp chín hoặc chưa hấp và sau đó được đông lạnh để bảo quản lâu dài.',
		   0,
		   100000)
GO



INSERT INTO [dbo].[KhachHang]
           ([hoten]
           ,[tendangnhap]
           ,[matkhau]
           ,[email]
           ,[diachi]
           ,[dienthoai]
           ,[ngaysinh]
           ,[RoleID]
		   ,[status])
     VALUES
           (N'Trần Phúc Long'
           ,'phuclong'
           ,'202cb962ac59075b964b07152d234b70'
           ,'phuclong@gmail.com'
           ,'Vũng Tàu'
           ,096784571
           ,'2004-10-10'
           ,2,
		   1)
GO
INSERT INTO [dbo].[KhachHang]
           ([hoten]
           ,[tendangnhap]
           ,[matkhau]
           ,[email]
           ,[diachi]
           ,[dienthoai]
           ,[ngaysinh]
           ,[RoleID],
		   [status])
     VALUES
           ('Admin'
           ,'admin'
           ,'202cb962ac59075b964b07152d234b70'
           ,null
           ,''
           ,null
           ,null
           ,1,
		   1)
GO
INSERT INTO [dbo].[KhachHang]
           ([hoten]
           ,[tendangnhap]
           ,[matkhau]
           ,[email]
           ,[diachi]
           ,[dienthoai]
           ,[ngaysinh]
           ,[RoleID],
		   [status])
     VALUES
           ('Staff'
           ,'Staff'
           ,'202cb962ac59075b964b07152d234b70'
           ,null
           ,null
           ,null
           ,null
           ,3,
		   1)
GO

INSERT INTO [dbo].[DonHang]
           ([thanhtoan]
           ,[giaohang]
           ,[ngaydat]
           ,[ngaygiao]
           ,[makh])
     VALUES
           ('COD',
		   'giao thành công',
		   '2024-12-14',
		   '2024-12-26',
		   1)
GO

INSERT INTO [dbo].[DonHang]
           ([thanhtoan]
           ,[giaohang]
           ,[ngaydat]
           ,[ngaygiao]
           ,[makh])
     VALUES
           ('COD',
		   'giao thành công',
		   '2024-11-14',
		   '2024-11-26',
		   2)
GO

INSERT INTO [dbo].[ChiTietDonHang]
           ([madon]
           ,[masp]
           ,[soluong]
           ,[gia]
           ,[tongsoluong]
           ,[tonggia]
           ,[status])
     VALUES
           (1,
		   1,
		   1,
		   70000,
		   1,
		   70000,
		   1)
GO

INSERT INTO [dbo].[ChiTietDonHang]
           ([madon]
           ,[masp]
           ,[soluong]
           ,[gia]
           ,[tongsoluong]
           ,[tonggia]
           ,[status])
     VALUES
           (2,
		   1,
		   1,
		   70000,
		   1,
		   70000,
		   1)
GO

create TRIGGER trg_HuyDatHang ON ChiTietDonHang FOR DELETE AS 
BEGIN
	UPDATE SanPham
	SET SoLuongTon = SoLuongTon + (SELECT soluong FROM deleted WHERE masp = SanPham.masp)
	FROM SanPham 
	JOIN deleted ON SanPham.masp = deleted.masp
	
END

