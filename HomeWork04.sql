-- 1. Khám nghiệm tử thi: Logic toán học của NULL với NOT IN
-- Tại sao NOT IN (1, 2, NULL) lại làm sụp đổ truy vấn?
-- Trong SQL, toán tử IN thực chất là một chuỗi các phép so sánh OR, còn NOT IN là một chuỗi các phép so sánh AND kết hợp với toán tử khác biệt (<> hoặc !=).
-- Biểu thức id NOT IN (1, 2, NULL) sẽ được SQL phân tách thành:
-- (id != 1) AND (id !- 2) AND (id != NULL)
-- Vấn đề nằm ở id != NULL:
-- Trong logic ba trị (Three-valued logic) của SQL, bất kỳ phép so sánh nào với NULL đều không trả về TRUE hay FALSE, mà trả về UNKNOWN.
-- Theo bảng chân trị của phép AND: TRUE AND UNKNOWN kết quả là UNKNOWN.
-- Vì kết quả cuối cùng của mệnh đề WHERE là UNKNOWN (không phải TRUE), SQL sẽ loại bỏ dòng đó.
-- Kết quả: Khi Subquery chứa dù chỉ một giá trị NULL, toàn bộ biểu thức NOT IN sẽ luôn trả về UNKNOWN, dẫn đến việc không có dòng nào được chọn.

-- 2. Giải pháp kiến trúc: "Vá" Subquery
-- Để code sống sót qua các đợt rác dữ liệu, bạn cần đảm bảo Subquery không bao giờ trả về giá trị NULL. Mệnh đề cần thêm vào là:
-- WHERE course_id IS NOT NULL.

-- 3. Thực thi:

CREATE DATABASE IF NOT EXISTS HomeWork04_Session07_db;
USE HomeWork04_Session07_db;

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    title NVARCHAR(200)
);

CREATE TABLE Enrollments (
    enroll_id INT PRIMARY KEY,
    course_id INT
);

INSERT INTO Courses (course_id, title) VALUES 
(1, N'Khóa học SQL'), 
(2, N'Khóa học Python'), 
(3, N'Khóa học Marketing (Ế)');

INSERT INTO Enrollments (enroll_id, course_id) VALUES 
(101, 1), 
(102, 2), 
(103, NULL);

SELECT c.*
FROM Courses c
WHERE NOT EXISTS (
    SELECT 1 
    FROM Enrollments e 
    WHERE e.course_id = c.course_id
);