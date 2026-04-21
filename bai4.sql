-- giải pháp 1 
SELECT *
FROM Orders
WHERE 
    failure_reason = 'KHACH_HUY'
    OR failure_reason = 'QUAN_DONG_CUA'
    OR failure_reason = 'KHONG_CO_TAI_XE'
    OR failure_reason = 'BOM_HANG';

-- giải pháp 2 
SELECT *
FROM Orders
WHERE failure_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);

/*
**SO SÁNH 
	3 tiêu chí 
    1.CODE sạch : với cách thứ 2 thì ta thấy code sẽ gọn gàng và dễ hiểu hơn 
    2.Mở rộng : cách 1 vừa dài và khó , cách 2 đơn giải chỉ cần thêm vào list 
    3.Hiệu năng : tương đương nhau 
*/

-- Bẫy dữ liệu WHERE failure_reason IN ()
-- nếu như vậy em sẽ ko gọi sql 
/*
IF reasons_list IS EMPTY THEN
    RETURN [] trả về mảng rỗng 
*/