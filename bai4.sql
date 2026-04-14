-- 2 giải pháp dll :
-- giải pháp 1: sửa trục tiếp (alter)
-- gải pháp 2: tạo cột mới  --> đổi tên
-- bảng so sánh 2 gải pháp
-- các tiêu chí         |  giải pháp 1(alter) |  giải pháp 2(tạo cột mới)
-- 1.Đơn giản           |  Rất nhanh          |  Phức tạp
-- 2.Hiệu năng          |  Có thể lock bảng   |  Ít ảnh hưởng hơn
-- 3.An toàn dữ liệu    |  Rủi ro nếu lỗi     |  An toàn hơn
-- 4.Hệ thống đang chạy |  Có thể downtime    |  Hạn chế downtime
-- chọn giải pháp 2

ALTER TABLE USERS ADD Phone_new VARCHAR(15);
UPDATE USERS SET Phone_new = Phone;
ALTER TABLE USERS DROP COLUMN Phone;
ALTER TABLE USERS CHANGE Phone_new Phone VARCHAR(15);
