USE `edu_db`;
-- BÀI 3
-- Thống kê xem mỗi giảng viên đang phụ trách bao nhiêu khóa học? (Hiển thị: Tên GV, Số lượng khóa học).

SELECT T. `Teacher_Id`, T. `Full_Name`, COUNT(C.`Course_Id`) AS `Số lượng khóa học`
FROM `courses` C
INNER JOIN `teachers`  T ON T. `Teacher_Id`  = C.`Teacher_Id`
GROUP BY T. `Teacher_Id`, T. `Full_Name`;

-- Tính tổng doanh thu của mỗi khóa học mang lại?
SELECT C. `Course_Id`, C.`Course_Name`, (COUNT(E. `Student_Id`) * C.`tuition_fee`) AS `Tổng doanh thu`
                                            
FROM `enrollments` E
INNER JOIN `courses` C ON C. `Course_Id` = E. `Course_Id`
GROUP BY C. `Course_Id`, C.`Course_Name`;
-- Tìm những sinh viên đăng ký từ 3 khóa học trở lên trong cùng một kỳ. In ra Tên sinh viên và Số lượng môn học.

SELECT S.`Students_Id`, S.`Full_Name`, COUNT(E.`Student_Id`) AS `Số lần đăng ký môn học`
FROM `enrollments` E
INNER JOIN `students` S ON S. `Students_Id` = E. `Student_Id`
GROUP BY S.`Students_Id`, S.`Full_Name`
HAVING COUNT(E.`Student_Id`) >=3 ;

-- Đánh giá chất lượng: Liệt kê các Khóa học có Điểm trung bình của sinh viên < 5.0.
SELECT C. `Course_Id`,  C. `Course_Name`, AVG(E. `Score`) AS `Điểm Trung Bình`
FROM `enrollments` E
INNER JOIN `courses` C ON C.`Course_Id` = E. `Course_Id`
GROUP BY C. `Course_Id`,  C. `Course_Name`
HAVING AVG(E. `Score`) < 5.0;