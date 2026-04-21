/*
Thay vì dùng COUNT(*),ta đưa một mệnh đề rẽ nhánh CASE WHEN vào bên trong hàm tổng hợp.
Với mỗi dòng dữ liệu của User: Ta kiểm tra trạng thái
Nếu status = 'CANCELLED': Ta gán cho nó giá trị là 1
Nếu không phải: Ta gán giá trị là 0
Cuối cùng: Hàm SUM() sẽ cộng tất cả các số 1 này lại, kết quả chính là tổng số đơn bị hủy của User đó

*/
use session6;
SELECT 
    user_id, 
    COUNT(*) AS total_bookings,
    SUM(status = 'CANCELLED') AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING 
    total_bookings >= 10 
    AND cancelled_bookings > 5;