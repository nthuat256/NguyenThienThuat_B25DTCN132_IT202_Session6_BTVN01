-- SUM(total_price) là hàm tổng hợp (aggregate function) chỉ có giá trị sau khi đã GROUP
-- sử dụng HAVING loại bỏ thành phố không có doanh thu
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'completed'
GROUP BY city
HAVING SUM(total_price) > 0;
