DROP DATABASE IF EXISTS CompanyDB;

CREATE DATABASE CompanyDB;
USE CompanyDB;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,     
    Status VARCHAR(20),      
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT DEFAULT 0,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES 
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), 
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),   
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),                
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),  
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');   
-- lấy danh sách  email
SELECT 
    FullName, 
    Email
FROM 
    CUSTOMERS
WHERE 
-- chỉ lấy khách ở hà nội
    City = 'Hà Nội' 
-- chỉ lấy khách nghỉ mua trên 6 tháng
    AND LastPurchaseDate < '2025-10-01'
    -- phải có email
    AND Email IS NOT NULL    
    -- email không được để trống
    AND Email <> ''           
    -- tài khoản phải còn hoạt động
    AND Status <> 'Locked';   
    
-- lý do không nên sử dụng select * là vì database sẽ tốn tài nguyên để đọc toàn bộ các cột, nếu dùng select * thì sẽ gây delay cho app, và nếu select * thì có thể vô tình lộ ra các thông tin nhạy cảm