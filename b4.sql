-- so sánh 2 giải pháp
-- | Tiêu chí               | Dùng OR                            | Dùng IN                               |
-- | Code sạch              | Dài, rối khi nhiều điều kiện       | Ngắn gọn, dễ đọc                      |
-- | Mở rộng (20+ lý do)    | Viết rất dài				         | Chỉ thêm vào list                     |
-- | Hiệu năng SQL Engine   | Có thể kém hơn                     | Tối ưu hơn 							 |

-- xử lý
-- Check ở Backend trước
-- Nếu không có điều kiện lọc > không query DB

SELECT order_id, status, reason
FROM Orders
WHERE reason IN ('KHACH_HUY','QUAN_DONG_CUA','KHONG_CO_TAI_XE','BOM_HANG');