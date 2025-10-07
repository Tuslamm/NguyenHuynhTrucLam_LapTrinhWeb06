CREATE DATABASE QL_BANHANG_LTW
GO
USE QL_BANHANG_LTW

CREATE TABLE NhaSanXuat
(
	MaNSX CHAR(5) PRIMARY KEY,
	TenNSX NVARCHAR(30) NOT NULL
)

CREATE TABLE Loai
(
	MaLoai CHAR(5) PRIMARY KEY,
	TenLoai NVARCHAR(30) NOT NULL
)	

CREATE TABLE KhachHang
(
	MaKH CHAR(5) PRIMARY KEY,
	TenKH NVARCHAR(30) NOT NULL,
	SoDT CHAR(11),
	MatKhau VARCHAR(30)
)

CREATE TABLE HoaDon
(
	MaHD CHAR(5) PRIMARY KEY,
	NgayTao DATE,
	MaKH CHAR(5) REFERENCES KhachHang(MaKH)
)


CREATE TABLE SanPham
(
	MaSP CHAR(5) PRIMARY KEY,
	TenSP NVARCHAR(30) NOT NULL,
	MaLoai CHAR(5) REFERENCES Loai(MaLoai),
	MaNSX CHAR(5) REFERENCES NhaSanXuat(MaNSX),
	Gia INT,
	Note NVARCHAR(MAX),
	Hinh NVARCHAR(500)
)

CREATE TABLE ChiTiet
(
	MaHD CHAR(5) REFERENCES HoaDon(MaHD),
	MaSP CHAR(5) REFERENCES SanPham(MaSP) ,
	SoLuong INT,
	PRIMARY KEY (MaHD, MaSP)
)

----INSERT VALUES----
-- Bảng NhaSanXuat 
INSERT INTO NhaSanXuat (MaNSX, TenNSX) VALUES
('NSX01', N'Công ty ABC'),
('NSX02', N'Công ty XYZ'),
('NSX03', N'Công ty DEF'),
('NSX04', N'Công ty GHI'),
('NSX05', N'Công ty JKL');

-- Bảng Loai 
INSERT INTO Loai (MaLoai, TenLoai) VALUES
('L001', N'Điện tử'),
('L002', N'Gia dụng'),
('L003', N'Thời trang'),
('L004', N'Ô tô'),
('L005', N'Đồ chơi');

-- Bảng KhachHang 
INSERT INTO KhachHang (MaKH, TenKH, SoDT, MatKhau) VALUES
('KH01', N'Nguyễn Văn A', '0912345678', 'pass123'),
('KH02', N'Trần Thị B', '0987654321', 'mypass'),
('KH03', N'Phạm Văn C', '0909123456', 'abc123'),
('KH04', N'Hoàng Thị D', '0911987654', '123abc'),
('KH05', N'Lê Văn E', '0934567890', 'pass456');

-- Bảng HoaDon
INSERT INTO HoaDon (MaHD, NgayTao, MaKH) VALUES
('HD01', '2025-10-01', 'KH01'),
('HD02', '2025-10-02', 'KH02'),
('HD03', '2025-10-03', 'KH03'),
('HD04', '2025-10-04', 'KH04'),
('HD05', '2025-10-05', 'KH05');

-- Bảng SanPham
INSERT INTO SanPham (MaSP, TenSP, MaLoai, MaNSX, Gia, Note, Hinh) VALUES
('SP01', N'Tivi Samsung', 'L001', 'NSX01', 15000000, N'Tivi 4K','https://images.samsung.com/is/image/samsung/p6pim/vn/qa85q60dakxxv/gallery/vn-qled-q60d-qa85q60dakxxv-543538611?$684_547_PNG$'),
('SP02', N'Máy giặt LG', 'L002', 'NSX02', 7000000, N'Máy giặt cửa trước', 'https://kinghome.vn/data/products/may-giat-cua-truoc-electrolux-9kg-ultimatecare-700-ewf9042r7sb-11661266264.jpg'),
('SP03', N'Áo thun nam', 'L003', 'NSX03', 200000, N'Áo cotton', 'https://g2000vn.com/wp-content/uploads/2023/06/156-2.jpg'),
('SP04', N'Ô tô Toyota', 'L004', 'NSX04', 500000000, N'Xe sedan', 'https://utourvietnam.vn/wp-content/uploads/2024/09/dong-xe-sedan.jpg'),
('SP05', N'Đồ chơi lego', 'L005', 'NSX05', 500000, N'Bộ xếp hình', 'https://jola.vn/cdn/720/Product/FdWrJOnXJ/1148-bo-xep-hinh-lego-1000-chi-tiet.jpg');

-- Bảng ChiTiet 
INSERT INTO ChiTiet (MaHD, MaSP, SoLuong) VALUES
('HD01', 'SP01', 1),
('HD02', 'SP02', 2),
('HD03', 'SP03', 3),
('HD04', 'SP04', 1),	
('HD05', 'SP05', 5);

-----