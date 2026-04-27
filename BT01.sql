
CREATE DATABASE session_5;
USE session_5;
-- Tạo bảng Restaurants 
CREATE TABLE Restaurants(
id INT AUTO_INCREMENT PRIMARY KEY,
restaurant_name VARCHAR(255),
address VARCHAR(255),
district VARCHAR(50),
rating DECIMAL(2,1)
);
-- THÊM DỮ LIỆU MẪU TEST 
INSERT INTO Restaurants (restaurant_name,address,district,rating) 
VALUES 
('Quán Ngon Q1', '123 Lê Lợi', 'Quận 1', 3.0),   -- Quán rating thấp ở Q1
('Nhà Hàng VIP Q1', '456 Đồng Khởi', 'Quận 1', 4.5), -- Quán rating cao ở Q1
('Cơm Tấm Q3', '789 Võ Văn Tần', 'Quận 3', 4.2),  -- Quán rating cao ở Q3
('Phở Q3', '101 Tú Xương', 'Quận 3', 3.5);       -- Quán rating thấp ở Q3
-- Câu lệnh SQL lỗi
-- SELECT restaurant_name ,address,rating 
-- FROM Restaurants
-- WHERE district ='Quận 1' or district ='Quận 3 ' and rating >4.0
-- Phân tích lỗi
-- Nguyên nhân : Do quy tắc ưu tiên toán tử trong Sql . Toán tử and luôn được ưu tiên thực hiện trước toán tử or 
-- vấn đề : Hệ thống sẽ hiểu điều kiện là quận 3 có rating >4.0 hoặc toàn bộ 1
-- Hậu quả : Khách hàng Vip thấy các quán ở quận 1 có rating thấp 2.0 đến 3.0 
-- Câu lệnh sửa sql đã sửa lỗi 
-- sử dụng dấu ngoặc đơn để ép hệ thống xử lúy nhóm quận trước
SELECT restaurant_name ,address,rating 
FROM Restaurants
WHERE (district ='Quận 1' or district='Quận 3')
AND rating >4.0;
