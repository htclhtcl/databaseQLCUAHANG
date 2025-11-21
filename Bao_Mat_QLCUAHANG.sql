--1. Tạo Login ở cấp Server
--Login là tài khoản cho phép kết nối vào SQL Server instance.
CREATE LOGIN AnhQuan WITH PASSWORD = '123456';

--2. Tạo User trong Database cụ thể
USE QLCUAHANG;
CREATE USER QuanAnh FOR LOGIN AnhQuan;

--3. Gán quyền cho user
GRANT CONNECT TO QuanAnh; -- Cho phép user kết nối database
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.CHI_TIET_DOANH_THU TO QuanAnh;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.DOANH_THU TO QuanAnh;
deny SELECT, INSERT, UPDATE, DELETE ON dbo.KHACH_HANG TO QuanAnh;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.NHAN_VIEN TO QuanAnh;
GRANT SELECT, INSERT, UPDATE, DELETE ON dbo.SAN_PHAM TO QuanAnh;
grant exec on dbo.sp_cong to QuanAnh
grant alter on dbo.sp_cong to QuanAnh