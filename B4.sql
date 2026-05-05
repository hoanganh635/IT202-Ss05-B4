-- GP1
SELECT * FROM Orders
WHERE status = 'KHACH_HUY' 
   OR status = 'QUAN_DONG_CUA' 
   OR status = 'KHONG_CO_TAI_XE' 
   OR status = 'BOM_HANG';
   
-- GP2
SELECT * FROM Orders
WHERE status IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

/* Tiêu chí           Giải pháp 1 (OR)                                                               Giải pháp 2 (IN
Mức độ code sạch	  Rất rối. Lặp lại tên cột nhiều lần khiến câu lệnh dài dòng.                    Rất gọn gàng. Dễ đọc, dễ hiểu mục đích là lọc trong một danh sách
Khả năng mở           Thảm họa. Code sẽ cực kỳ dài, khó kiểm soát dấu ngoặc và dễ sai sót.			 Tuyệt vời. Chỉ cần thêm phần tử vào trong ngoặc đơn, cấu trúc không đổi.
 (với 20 lý do)
 */
 
 -- GP2 tot hon
 
 /* Truy vấn lấy danh sách đơn hàng không thành công cho CSKH */
SELECT 
    order_id, 
    customer_name, 
    statuss, 
    created_at 
FROM Orders
WHERE status IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC;
 
 