create database bai3;
use bai3;


-- luồng thực thi 

-- from Bookings  lấy dữ liệu
-- group by user_id  gom theo user
-- count  tổng đơn
-- sum  số đơn bị hủy
-- having  lọc theo 2 điều kiện



CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at enum ('PENDING', 'COMPLETED', 'CANCELLED')
);

SELECT 
user_id,
COUNT(*) AS total_bookings,
SUM(
CASE 
WHEN status = 'CANCELLED' THEN 1 
ELSE 0 
	END )AS cancelled_bookings
FROM Bookings
GROUP BY user_id
HAVING COUNT(*) >= 10
   AND SUM
   (CASE 
               WHEN status = 'CANCELLED' THEN 1 
               ELSE 0 
           END) > 5;