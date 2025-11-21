-- Xem toàn bộ dữ liệu trong từng bảng
SELECT * FROM CUA_HANG;
SELECT * FROM NHAN_VIEN;
SELECT * FROM SAN_PHAM;
SELECT * FROM KHACH_HANG;
SELECT * FROM DOANH_THU;
SELECT * FROM CHI_TIET_DOANH_THU;

-- Kiểm tra tính liên kết giữa doanh thu và chi tiết doanh thu
SELECT DT.MaDoanhThu, SUM(CT.SoLuongBan * CT.DonGiaBan) AS TongBan,
       DT.DoanhThu
FROM DOANH_THU DT
JOIN CHI_TIET_DOANH_THU CT ON DT.MaDoanhThu = CT.MaDoanhThu
GROUP BY DT.MaDoanhThu, DT.DoanhThu;

-- Kiểm tra khóa ngoại (ví dụ cập nhật sai)
UPDATE NHAN_VIEN SET MaCuaHang = 'CH999' WHERE MaNhanVien = 'NV01';
-- → Sẽ báo lỗi do CH999 không tồn tại trong bảng CUA_HANG.


-- 5.1chỉ mục 
CREATE INDEX IX_DoanhThu_Ngay ON DOANH_THU(Ngay);


-- 5.2View
CREATE VIEW VW_DoanhThuTheoCuaHang AS
SELECT C.TenCuaHang, SUM(D.DoanhThu) AS TongDoanhThu
FROM CUA_HANG C
JOIN DOANH_THU D ON C.MaCuaHang = D.MaCuaHang
GROUP BY C.TenCuaHang;

SELECT * FROM VW_DoanhThuTheoCuaHang;


--  5.3thủ tucj lưu trữ
CREATE PROCEDURE SP_TimNhanVienTheoCuaHang
    @MaCuaHang CHAR(5)
AS
SELECT TenNhanVien, ViTriCongViec
FROM NHAN_VIEN
WHERE MaCuaHang = @MaCuaHang;
EXEC SP_TimNhanVienTheoCuaHang 'CH001';


-- 5.4Tính tổng người dùng định nghĩa 
CREATE FUNCTION FN_TongDoanhThu (@MaCuaHang CHAR(5))
RETURNS MONEY
AS
BEGIN
  DECLARE @Tong MONEY
  SELECT @Tong = SUM(DoanhThu)
  FROM DOANH_THU
  WHERE MaCuaHang = @MaCuaHang
  RETURN @Tong
END;
SELECT MaCuaHang, dbo.FN_TongDoanhThu(MaCuaHang) AS TongDoanhThu
FROM CUA_HANG;
