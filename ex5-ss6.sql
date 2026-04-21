-- TÌM PHÒNG KHÁCH SẠN KHÔNG BAO GIỜ ĐƯỢC ĐẶT (INVENTORY CHẾT)
-- Điều kiện:
-- - Room tồn tại trong bảng Rooms
-- - Không xuất hiện trong bảng Bookings
SELECT 
    r.room_id,
    r.room_name
FROM Rooms r

-- Ghép phòng với bảng booking theo room_id
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id

-- Nếu phòng chưa từng được đặt → cột từ Bookings sẽ NULL
WHERE b.room_id IS NULL

ORDER BY r.room_id;