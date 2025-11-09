--1. Thêm 7 khách hàng (trong đó có 1 người không có email)
INSERT INTO Customer (name, email, phone, points) VALUES
('Nguyễn Văn An', 'an@email.com', '0901234567', 150),
('Trần Thị Bình', 'binh@email.com', '0912345678', 200),
('Lê Văn Cường', NULL, '0923456789', 80),
('Phạm Thị Dung', 'dung@email.com', '0934567890', 320),
('Hoàng Văn Em', 'em@email.com', '0945678901', 450),
('Võ Thị Lan', 'lan@email.com', '0956789012', 180),
('Đỗ Văn Nam', 'nam@email.com', '0967890123', 500);
--2. Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
SELECT DISTINCT name
FROM Customer;
--3. Tìm các khách hàng chưa có email (IS NULL)
SELECT *
FROM Customer
WHERE email IS NULL;
--4. Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất (gợi ý: dùng OFFSET)
SELECT *
FROM Customer
ORDER BY points DESC
LIMIT 3 OFFSET 1;
--5. Sắp xếp danh sách khách hàng theo tên giảm dần
SELECT *
FROM Customer
ORDER BY name DESC;