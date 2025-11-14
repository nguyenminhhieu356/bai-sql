create database quan_ly_sinh_vien;
use quan_ly_sinh_vien;

create table student(
student_id int primary key auto_increment,
full_name Varchar(100) Not null unique,
date_of_birth date not null,
sex bit default 1, -- 0:nữ; 1:nam
phone varchar(11) not null unique,
address varchar(150) not null,
 point INT NOT NULL DEFAULT 100 CHECK (point >= 0)
 );
 
 INSERT INTO student(full_name, date_of_birth, sex, phone, address, point)
VALUES
('Nguyen Van A', '2003-05-12', 1, '0911111111', 'Ha Noi', 75),
('Tran Thi B', '2004-03-22', 0, '0922222222', 'Hai Phong', 82),
('Le Van C', '2003-11-02', 1, '0933333333', 'Nam Dinh', 65),
('Pham Thi D', '2002-09-12', 0, '0944444444', 'Ha Noi', 50),
('Hoang Van E', '2004-01-15', 1, '0955555555', 'Thanh Hoa', 45),
('Do Thi F', '2003-07-09', 0, '0966666666', 'Nghe An', 90),
('Bui Van G', '2003-06-21', 1, '0977777777', 'Ha Tinh', 28),
('Vu Thi H', '2004-02-28', 0, '0988888888', 'Ha Noi', 88),
('Phan Van K', '2002-12-01', 1, '0999999999', 'Ninh Binh', 32),
('Dang Thi L', '2003-10-10', 0, '0900000000', 'Hai Duong', 95);

UPDATE Student
SET point = 60
WHERE sex = 1;

DELETE FROM Student
WHERE point < 30;

SELECT student_id AS'Ma Sinh Vien', full_name AS'Ho va ten',IF (Sex = 1, N'Nam', N'Nữ') AS 'GioiTinh' , point AS'Diem'
FROM Student;

SELECT full_name, date_of_birth, sex, point
FROM Student
WHERE point >= 80;



