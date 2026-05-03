USE `edu_db`;

-- BÀI 04
-- Tìm những sinh viên có độ tuổi trẻ hơn sinh viên có mã "SV001"
-- Ở ĐÂY SV001 LÀ ID 1
SELECT `Students_Id`, `Full_Name`, (YEAR(NOW()) - YEAR(`Date_Of_Birth`)) AS `Tuổi` 
FROM `students`
WHERE (YEAR(NOW()) - YEAR(`Date_Of_Birth`)) <= (SELECT  YEAR(NOW()) - YEAR(`Date_Of_Birth`)
												FROM `students`
                                                WHERE `Students_Id` = 1)
GROUP BY `Students_Id`, `Full_Name`;

-- Phòng học vụ cần trao học bổng. Hãy tìm ra thông tin (Tên, Mã SV, Điểm) của thủ khoa môn "Tiếng Anh Giao Tiếp". (Lưu ý: Nếu nhiều sinh viên cùng điểm cao nhất thì phải hiện tất cả).
-- GIẢ SỬ LÀ MÔN Lập trình Web
SELECT S.`Students_Id`, S.`Full_Name`, E. `Score`
FROM `enrollments` E
INNER JOIN `students` S ON S.`Students_Id` =  E. `Student_Id`
INNER JOIN `courses` C ON C. `Course_Id`  = E. `Course_Id`
WHERE C. `Course_Name`  = 'Lập trình Web'
GROUP BY S.`Students_Id`, S.`Full_Name`, E. `Score`
HAVING E. `Score` = (SELECT MAX(TEMP. `Điểm`) 
					 FROM (SELECT E1. `Score` AS `Điểm`
						   FROM `enrollments` E1
                           INNER JOIN `courses` C1 ON C1.`Course_Id`  = E1. `Course_Id`
                           WHERE C1. `Course_Name` = 'Lập trình Web') AS `TEMP`);
                           
-- Tìm những Sinh viên chưa đăng ký bất kỳ khóa học nào.
SELECT `Students_Id`, `Full_Name`
FROM `students`
WHERE `Students_Id` NOT IN (SELECT DISTINCT `Student_Id` FROM `enrollments`);

-- Nhà trường quyết định hủy khóa học "Triết học". Tuy nhiên, nếu dùng lệnh DELETE xóa khóa học này ngay lập tức, MySQL sẽ báo lỗi vì đang có sinh viên đăng ký môn này. Viết 2 câu lệnh DELETE theo đúng thứ tự để xóa hoàn toàn khóa học này khỏi hệ thống mà không bị lỗi. 
-- LÔI LÀ VÌ CÓ KHÓA HỌC LIÊN KẾT VỚI BẢNG ĐĂNG KÝ KHÓA HỌC NÊN SẼ KHÔNG XÓA ĐƯỢC 
-- XÓA Ở BẢNG ĐĂNG KÝ TRƯỚC
-- GIẢ SỬ  Triết học = Deep Learning
DELETE FROM `enrollments`
WHERE `Course_Id` = 5;

-- XÓA Ở BẢNG COURSE
DELETE FROM `courses`
WHERE `Course_Id` = 5;

-- CÁCH KHÁC:  SỬ DUNG ON DELETE CASCADE
