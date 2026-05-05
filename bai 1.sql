create database hospital1;
use hospital1;
create table patients (
    patient_id int primary key,
    full_name varchar(100),
    age int,
    room_number int,
    hiv_status varchar(50),
    mental_health_history varchar(255)
);
insert into patients (patient_id, full_name, age, room_number, hiv_status, mental_health_history) values
(1, 'minh thu', 30, 101, 'negative', 'none'),
(2, 'hong van', 40, 102, 'positive', 'anxiety'),
(3, 'cao cường', 25, 103, 'negative', 'none');
-- 1 tạo bảng view
-- tạo view chỉ hiển thị các cột và thêm điều kiện age >= 0 để đảm bảo dữ liệu hợp lệ khi update
create view reception_patient_view as
select patient_id, full_name, age, room_number
from patients
where age >= 0
-- 2 thêm ràng buộc with check option
-- Sử dụng with check option để ngăn chặn các hành động thêm sửa xoá giá trị tuổi nhỏ hơn 0 thông qua View
with check option;
-- 3 kiểm tra view chỉ hiển thị dữ liệu an toàn không có hiv_status và mental_health_history
select * from reception_patient_view;
-- update hợp lệ vì age > 0 nên thỏa điều kiện của view và được phép cập nhật
update reception_patient_view
set age = 35
where patient_id = 1;
-- update không hợp lệ vì age < 0 vi phạm điều kiện where age >= 0 trong view nên sẽ bị mysql chặn lại
update reception_patient_view
set age = -5
where patient_id = 2;