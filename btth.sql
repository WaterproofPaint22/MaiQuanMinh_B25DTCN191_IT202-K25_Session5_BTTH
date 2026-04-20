-- 1. Giải thích sự khác biệt:
-- - INNER JOIN: Chỉ trả về các bản ghi khi có sự khớp nhau ở cả hai bảng. Nếu một dòng ở bảng A không tìm thấy giá trị tương ứng ở bảng B, dòng đó sẽ bị loại bỏ khỏi kết quả.
-- - LEFT JOIN: Trả về tất cả các bản ghi từ bảng bên trái và các bản ghi khớp từ bảng bên phải. Nếu không khớp, các cột của bảng bên phải sẽ hiển thị giá trị NULL.
-- - Tại sao không gom chung một bảng: Để tránh dư thừa dữ liệu, đảm bảo tính toàn vẹn dữ liệu và tối ưu hóa việc cập nhật và quản lý.

-- 2. Câu lệnh SQL hiển thị tất cả phòng ban (kể cả chưa có nhân viên):
select d.DeptName, e.Name
from Departments d
left join Employees e on d.DeptID = e.DeptID;

-- 3. Phân tích lỗi:
-- - Thiếu sót: Thiếu mệnh đề ON để xác định điều kiện liên kết giữa hai bảng.
-- - Hậu quả: Mỗi dòng của bảng Orders sẽ kết hợp với mọi dòng của bảng Customers, dẫn đến dữ liệu sai lệch và làm chậm hệ thống.
-- - Sửa lại:
select * 
from Orders o
join Customers c on o.CustomerID = c.CustomerID;