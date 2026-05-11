create database session06_ex02;
use session06_ex02;

-- 1. Phân tích lỗi:
/*
	Khi dùng GROUP BY hotel_id,
    mỗi nhóm chỉ còn 1 dòng đại diện cho khách sạn.

	MIN(price_per_night) là giá trị tổng hợp hợp lệ.
	Nhưng room_name không nằm trong GROUP BY
		và cũng không dùng hàm tổng hợp.

	Database không biết phải lấy room_name nào
	trong nhóm đó => vi phạm quy tắc GROUP BY.

	Vì vậy MySQL Strict Mode báo lỗi ONLY_FULL_GROUP_BY.
*/

-- 2. Câu SQL đúng:

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id;