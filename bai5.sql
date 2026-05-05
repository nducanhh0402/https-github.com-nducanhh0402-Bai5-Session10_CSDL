-- ==============================================================
-- BƯỚC 1: LÀM SẠCH MÔI TRƯỜNG (Dọn dẹp các bảng/view cũ nếu có)
-- ==============================================================
DROP VIEW IF EXISTS National_Record_View;
DROP TABLE IF EXISTS Records_North;
DROP TABLE IF EXISTS Records_South;

-- ==============================================================
-- BƯỚC 2: KHỞI TẠO CẤU TRÚC BẢNG (Physical Layer)
-- ==============================================================

-- 2.1. Chi nhánh miền Bắc
CREATE TABLE Records_North (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- 2.2. Chi nhánh miền Nam
CREATE TABLE Records_South (
    Record_ID INT PRIMARY KEY,
    Patient_Name VARCHAR(100),
    Diagnosis TEXT,
    Record_Date DATE
);

-- ==============================================================
-- BƯỚC 3: CHÈN DỮ LIỆU MẪU (Bao gồm dữ liệu trùng ID)
-- ==============================================================

-- Chèn dữ liệu mẫu (Gồm cả trường hợp trùng ID = 1 để kiểm thử)
INSERT INTO Records_North VALUES 
(1, 'Nguyen Van A', 'Flu', '2026-04-28'),
(2, 'Pham Thi C', 'Headache', '2026-04-29');

INSERT INTO Records_South VALUES 
(1, 'Le Thi B', 'Cold', '2026-04-28'),
(3, 'Tran Van D', 'Fever', '2026-04-30');

-- ==============================================================
-- BƯỚC 4: TẠO VIEW TỔNG HỢP (Virtualization Layer)
-- ==============================================================

CREATE VIEW National_Record_View AS
-- Lấy dữ liệu miền Bắc, tự động cấy thêm cột ảo 'North'
SELECT 
    Record_ID, 
    Patient_Name, 
    Diagnosis, 
    Record_Date, 
    'North' AS Branch_Name 
FROM Records_North

UNION ALL

-- Lấy dữ liệu miền Nam, tự động cấy thêm cột ảo 'South'
SELECT 
    Record_ID, 
    Patient_Name, 
    Diagnosis, 
    Record_Date, 
    'South' AS Branch_Name 
FROM Records_South;

-- ==============================================================
-- BƯỚC 5: TRUY VẤN VÀ KIỂM THỬ (Testing)
-- ==============================================================

-- Giám đốc tra cứu toàn quốc
SELECT * FROM National_Record_View ORDER BY Branch_Name, Record_ID;