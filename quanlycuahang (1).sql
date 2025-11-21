USE master;
GO
IF exists(Select * from sysdatabases where name='QLCUAHANG')
	DROP DATABASE QLCUAHANG;
GO

-- 1. TẠO CƠ SỞ DỮ LIỆU

CREATE DATABASE QLCUAHANG;
GO
USE QLCUAHANG;
GO
-- 2. TẠO CÁC BẢNG (TABLES)

-- 2.1. Tạo bảng CUA_HANG
CREATE TABLE CUA_HANG (
    MaCuaHang CHAR(5) PRIMARY KEY NOT NULL,
    TenCuaHang NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255)
);

-- 2.2. Tạo bảng SAN_PHAM
CREATE TABLE SAN_PHAM (
    MaSanPham CHAR(8) PRIMARY KEY NOT NULL,
    TenSanPham NVARCHAR(150) NOT NULL,
    DonGia MONEY NOT NULL CHECK (DonGia > 0),
    SoLuongTonKho INT NOT NULL DEFAULT 0 CHECK (SoLuongTonKho >= 0)
);

-- 2.3. Tạo bảng NHAN_VIEN
CREATE TABLE NHAN_VIEN (
    MaNhanVien CHAR(6) PRIMARY KEY NOT NULL,
    TenNhanVien NVARCHAR(100) NOT NULL,
    ViTriCongViec NVARCHAR(50) NOT NULL,
    -- Khóa ngoại liên kết với CUA_HANG
    MaCuaHang CHAR(5) FOREIGN KEY REFERENCES CUA_HANG(MaCuaHang) NOT NULL
);

-- 2.4. Tạo bảng KHACH_HANG
CREATE TABLE KHACH_HANG (
    MaKhachHang CHAR(8) PRIMARY KEY NOT NULL,
    TenKhachHang NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255)
);

-- 2.5. Tạo bảng DOANH_THU (Ghi nhận giao dịch/hóa đơn tổng)
CREATE TABLE DOANH_THU (
    MaDoanhThu CHAR(10) PRIMARY KEY NOT NULL,
    -- Khóa ngoại liên kết với CUA_HANG
    MaCuaHang CHAR(5) FOREIGN KEY REFERENCES CUA_HANG(MaCuaHang) NOT NULL,
    Ngay DATE NOT NULL DEFAULT GETDATE(),
    DoanhThu MONEY NOT NULL CHECK (DoanhThu >= 0)
    -- Ghi chú: Có thể thêm cột MaKhachHang (FK) nếu muốn theo dõi khách hàng
);

-- 2.6. Tạo bảng CHI_TIET_DOANH_THU (Chi tiết từng sản phẩm trong giao dịch)
CREATE TABLE CHI_TIET_DOANH_THU (
    -- Khóa ngoại liên kết với DOANH_THU
    MaDoanhThu CHAR(10) FOREIGN KEY REFERENCES DOANH_THU(MaDoanhThu) NOT NULL,
    -- Khóa ngoại liên kết với SAN_PHAM
    MaSanPham CHAR(8) FOREIGN KEY REFERENCES SAN_PHAM(MaSanPham) NOT NULL,
    SoLuongBan INT NOT NULL CHECK (SoLuongBan > 0),
    DonGiaBan MONEY NOT NULL CHECK (DonGiaBan > 0),
    -- Thiết lập Khóa chính kết hợp
    PRIMARY KEY (MaDoanhThu, MaSanPham)
);

-- ******************************************************
-- 3. CHÈN DỮ LIỆU MẪU (INSERT DATA)
-- ******************************************************

-- 3.1. Chèn dữ liệu CUA_HANG (5 bản ghi)
INSERT INTO CUA_HANG (MaCuaHang, TenCuaHang, DiaChi) VALUES
('CH001', N'Cửa hàng Hai Bà Trưng', N'123 Hai Bà Trưng, Q.1'),
('CH002', N'Cửa hàng Nguyễn Trãi', N'456 Nguyễn Trãi, Q.5'),
('CH003', N'Cửa hàng Gò Vấp', N'789 Quang Trung, Gò Vấp'),
('CH004', N'Cửa hàng Tân Bình', N'101 Cộng Hòa, Tân Bình'),
('CH005', N'Cửa hàng Thủ Đức', N'202 Võ Văn Ngân, Thủ Đức');

-- 3.2. Chèn dữ liệu SAN_PHAM (8 bản ghi)
INSERT INTO SAN_PHAM (MaSanPham, TenSanPham, DonGia, SoLuongTonKho) VALUES
('SP000001', N'Cà phê sữa đá', 25000, 500),
('SP000002', N'Trà đào cam sả', 30000, 450),
('SP000003', N'Bánh mì xúc xích', 20000, 300),
('SP000004', N'Nước suối', 10000, 1000),
('SP000005', N'Bánh ngọt kem', 35000, 200),
('SP000006', N'Trà sữa trân châu', 40000, 350),
('SP000007', N'Hộp cơm trưa', 55000, 150),
('SP000008', N'Bánh phô mai', 45000, 250);

-- 3.3. Chèn dữ liệu NHAN_VIEN (6 bản ghi)
INSERT INTO NHAN_VIEN (MaNhanVien, TenNhanVien, ViTriCongViec, MaCuaHang) VALUES
('NV0001', N'Trần Văn A', N'Quản lý', 'CH001'),
('NV0002', N'Lê Thị B', N'Thu ngân', 'CH001'),
('NV0003', N'Nguyễn Văn C', N'Quản lý', 'CH002'),
('NV0004', N'Phạm Thị D', N'Bán hàng', 'CH002'),
('NV0005', N'Đỗ Minh E', N'Thu ngân', 'CH003'),
('NV0006', N'Vũ Kim F', N'Quản lý', 'CH003');

-- 3.4. Chèn dữ liệu KHACH_HANG (5 bản ghi)
INSERT INTO KHACH_HANG (MaKhachHang, TenKhachHang, DiaChi) VALUES
('KH000001', N'Ngô Tấn Lợi', N'Bình Thạnh'),
('KH000002', N'Đặng Phương Anh', N'Quận 1'),
('KH000003', N'Hà Văn Toàn', N'Quận 5'),
('KH000004', N'Trần Hoài Thương', N'Tân Bình'),
('KH000005', N'Võ Đức Minh', N'Thủ Đức');

-- 3.5. Chèn dữ liệu DOANH_THU (5 bản ghi)
-- Ghi chú: DT00000004 được chèn với giá trị 150000, sẽ được cập nhật sau để khớp với chi tiết
INSERT INTO DOANH_THU (MaDoanhThu, MaCuaHang, Ngay, DoanhThu) VALUES
('DT00000001', 'CH001', '2025-10-18', 125000), -- Chi tiết: 125000
('DT00000002', 'CH002', '2025-10-18', 75000),  -- Chi tiết: 75000
('DT00000003', 'CH001', '2025-10-19', 100000), -- Chi tiết: 100000
('DT00000004', 'CH003', '2025-10-19', 150000), -- Lỗi, chi tiết là 160000. Sẽ sửa bên dưới.
('DT00000005', 'CH002', '2025-10-20', 60000);  -- Chi tiết: 60000

-- ******************************************************
-- 4. CẬP NHẬT DỮ LIỆU ĐỂ ĐẢM BẢO TÍNH NHẤT QUÁN (OPTIONAL)
-- ******************************************************

-- Cập nhật giá trị DoanhThu của bản ghi DT00000004 từ 150000 thành 160000
-- để khớp với tổng tiền trong bảng CHI_TIET_DOANH_THU sẽ được chèn.
UPDATE DOANH_THU
SET DoanhThu = 160000
WHERE MaDoanhThu = 'DT00000004';

-- ******************************************************
-- 5. CHÈN DỮ LIỆU CHI_TIET_DOANH_THU
-- ******************************************************

INSERT INTO CHI_TIET_DOANH_THU (MaDoanhThu, MaSanPham, SoLuongBan, DonGiaBan) VALUES
-- DT00000001: 2*25000 + 1*30000 + 1*20000 + 2*12500 = 125000
('DT00000001', 'SP000001', 2, 25000),
('DT00000001', 'SP000002', 1, 30000),
('DT00000001', 'SP000003', 1, 20000),
('DT00000001', 'SP000004', 2, 12500),

-- DT00000002: 3*25000 = 75000
('DT00000002', 'SP000001', 3, 25000),

-- DT00000003: 2*35000 + 3*10000 = 100000
('DT00000003', 'SP000005', 2, 35000),
('DT00000003', 'SP000004', 3, 10000),

-- DT00000004: 4*40000 = 160000
('DT00000004', 'SP000006', 4, 40000),

-- DT00000005: 3*20000 = 60000
('DT00000005', 'SP000003', 3, 20000);