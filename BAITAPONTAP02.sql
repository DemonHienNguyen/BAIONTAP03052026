-- baitapthuchanh02
-- In ra danh sách tất cả Khóa học kèm theo tên giảng viên dạy khóa đó. Đảm bảo khóa học chưa có giảng viên vẫn phải xuất hiện trong báo cáo. 

USE `edu_db`;
SELECT GROUP_CONCAT(C.`Course_Id`) AS `Id Khóa học`, GROUP_CONCAT(C.`Course_Name`) AS `Tên khóa học`, T.`Full_Name`
FROM `courses` C
LEFT JOIN `teachers` T ON T.`Teacher_Id` = C.`Teacher_Id`
GROUP BY  T.`Full_Name`;
-- Tìm danh sách sinh viên sinh năm 2005.
SELECT *
FROM `students`
WHERE YEAR(`Date_Of_Birth`) = '2005';

-- In ra bảng điểm của riêng môn "Lập trình Web" (Gồm: Tên SV, Mã SV, Điểm thi). Sắp xếp điểm từ cao xuống thấp.
SELECT S. `Full_Name`, S.`Students_Id` AS `Mã sinh Viên`, E.`Score`
FROM `enrollments` E
INNER JOIN `students` S ON S.`Students_Id` = E.`Student_Id`
INNER JOIN `courses` C ON C.`Course_Id` = E. `Course_Id`
WHERE C. `Course_Name` = 'Lập trình Web'
ORDER BY E. `Score` DESC;

-- In ra 1 báo cáo tổng hợp toàn trung tâm gồm: Tên Sinh Viên, Tên Khóa Học, và Tên Giảng Viên phụ trách khóa đó. 
SELECT S.`Full_Name` AS `Tên sinh viên`, C.`Course_Name` AS `Tên Khóa học`, T.`Full_Name` AS `Tên giảng viên`
FROM `enrollments` E
INNER JOIN `students` S ON S.`Students_Id` = E.`Student_Id`
INNER JOIN `courses` C ON C.`Course_Id` = E.`Course_Id`
INNER JOIN `teachers` T ON T.`Teacher_Id` = C.`Teacher_Id`;