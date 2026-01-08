drop database if exists hospital;
create database hospital;
use hospital;
-- bang patients
create table patients (
patient_id varchar(10) primary key,
full_name varchar(100) not null,
dob date not null,
gender enum ('male','female','other'),
phone varchar(15) not null unique,
address varchar(200) not null
);
-- bang doctors
create table doctors (
doctor_id varchar(10) primary key,
full_name varchar(100) not null,
specialization varchar(50) not null,
years_of_experience int check (years_of_experience >= 0),
consultation_fee decimal(10,2) not null check (consultation_fee >= 0)
);
-- bang appointments
create table appointments (
appointment_id int primary key,
patient_id varchar(10),
doctor_id varchar(10),
appointment_date timestamp not null,
status enum ('scheduled','completed','cancelled'),
constraint fk_patient foreign key (patient_id) references patients(patient_id),
constraint fk_doctor foreign key (doctor_id) references doctors(doctor_id)
);
-- bang payments
create table payments (
payment_id int primary key,
appointment_id int unique,
payment_method varchar(50) not null,
payment_date timestamp default current_timestamp,
amount decimal(10,2) not null check (amount >= 0),
constraint fk_appointment foreign key (appointment_id) references appointments(appointment_id)
);
-- patients
insert into patients values
('p001','nguyen van an','1995-03-15','male','0912345678','hanoi, vietnam'),
('p002','tran thi binh','1998-07-22','female','0923456789','ho chi minh, vietnam'),
('p003','le minh chau','2000-12-05','other','0934567890','da nang, vietnam'),
('p004','pham hoang duc','1987-09-10','male','0945678901','can tho, vietnam'),
('p005','vu thi hoa','1992-01-28','female','0956789012','hai phong, vietnam');


-- doctors
insert into doctors values
('d001','nguyen van minh','noi',10,500.00),
('d002','tran thi lan','ngoai',15,700.00),
('d003','le hoang nam','nhi',8,400.00),
('d004','pham quang huy','tim mach',20,900.00),
('d005','vu thi mai','da lieu',5,350.00),
('d006','nguyen thanh tung','than kinh',12,800.00),
('d007','do minh khoa','chan thuong',7,450.00),
('d008','bui ngoc anh','san khoa',18,850.00);


-- appointments
insert into appointments values
(1,'p001','d001','2025-03-01 08:00:00','completed'),
(2,'p002','d002','2025-03-01 09:30:00','completed'),
(3,'p003','d003','2025-03-02 10:00:00','scheduled'),
(4,'p004','d004','2025-03-02 14:00:00','completed'),
(5,'p005','d005','2025-03-03 15:30:00','cancelled');
 
 
 
-- payments
insert into payments values
(1,1,'cash','2025-03-01 08:45:00',500.00),
(2,2,'credit card','2025-03-01 10:00:00',700.00),
(3,4,'bank transfer','2025-03-02 15:00:00',900.00),
(4,5,'credit card','2025-03-04 11:00:00',700.00),
(5,3,'cash','2025-03-05 14:00:00',850.00);


-- cau 3
update patients set phone = '0999888777'where patient_id = 'p003';
-- cau 4
update doctors
set years_of_experience = years_of_experience + 1,consultation_fee = consultation_fee * 1.2
where doctor_id = 'd001';
-- cau 5
delete from appointments where status ='cancelled' and appointment_date <'2025-03-01';
-- cau 6
select doctor_id, full_name, specialization from doctors where years_of_experience >5;
-- cau 7
select patient_id, full_name, phone from patients where full_name like'%nguyen%';
-- cau 8
select appointment_id, appointment_date, status from appointments order by appointment_date asc;
-- cau 9
select * from payments where payment_method ='cash' limit 3;
-- cau 10
select doctor_id, full_name from doctors limit 3 offset 1;
-- cau 11
select a.appointment_id, p.full_name as patient_name, d.full_name as doctor_name, a.status
from appointments a
join patients p on a.patient_id = p.patient_id
join doctors d on a.doctor_id = d.doctor_id
where a.status = 'completed';
-- cau 12
select d.doctor_id, d.full_name, a.appointment_id from doctors d
left join appointments a on d.doctor_id = a.doctor_id;
-- cau 13
select payment_method, sum(amount) as total_revenue from payments
group by payment_method;
-- cau 14
select d.doctor_id, d.full_name, count(a.appointment_id) as total_appointments from doctors d
join appointments a on d.doctor_id = a.doctor_id
group by d.doctor_id, d.full_name
having count(a.appointment_id) >= 2;
-- cau 15
select doctor_id, full_name, consultation_fee from doctors
where consultation_fee > (select avg(consultation_fee) from doctors);

