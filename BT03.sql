-- Cơ chế Short-circuit (Dừng sớm). Giả sử đang kiểm tra để tìm một dữ liệu có tồn tại trong một bảng chứa dữ liệu lớn thì khi tìm thấy được 1 giá trị phù hợp thì:
-- EXISTS lập tức trả về TRUE
-- engine dừng tìm kiếm ngay
-- không cần đọc thêm hàng nghìn dòng dữ liệu khác của bảng chứa dữ liệu lớn ấy nữa


-- trong trường hợp này, bạn B lại là người chiến thắng về mặt hiệu năng bởi vì Where Not In sẽ lấy toàn bộ dữ liệu bảng students và tạo ra một tập dữ liệu lớn rồi sẽ 
-- kiểm tra từng student một có nằm trong tập đấy không mà dữ liệu ấy chứa tận 5 triệu học viên vì thế sẽ gây tốn tài nguyên, không được tối ưu về mặt hiệu năng. Trong khi đó thì Where Not Exists thì có cơ chế "Dừng sớm" giúp tối ưu tài nguyên hơn tăng hiệu năng xử lý dữ liệu

SELECT s.email 
FROM Students s 
WHERE NOT EXISTS (SELECT * FROM Payments p WHERE p.student_id = s.id AND YEAR(p.payment_date) = 2024);