create database CenterManagement;

use CenterManagement;

create table Course (
	Id int primary key auto_increment,
    Name varchar(255) not null,
    GiangVien varchar(255) not null,
    Price decimal(12,2) ,
    Time time
    );

create table Student (
	Student_id int primary key auto_increment,
    name varchar(255) not null,
    email varchar(100),
    phone varchar(15),
    brith date
    );
    
create table Enrollment (
	Enrollment_id varchar(20) ,
    Enrollment_date date,	
	Payment_methods enum ("Cash","Bank")
  );
    
create table Enrollment_Detail (
	status enum ("Dang hoc", "Bao luu"),
    Final_course int
    -- foreign key (id_student) references Student(Student_id)
);

alter table Enrollment
add Note text;

alter table Course
change GiangVien GiaoVien varchar(255);

drop table Enrollment_Detail;
drop table  Enrollment;

insert into Course (Name,GiaoVien,Price,Time)
values 
('Lap Trinh C','Nguyen Van A',3000000,300),
('Lap Trinh Python','Trần Anh',2500000,200),
('Javascript','Trần Anh',4000000,300),
('Database','Le Thanh',2800000,200),
('Html','Tran Duc Hai',3000000,300);

insert into Student (name, email, phone, brith)
values
('Nguyen Van Dat','dat123@gmail.com','0899999999','2004-01-19'),
('Nguyen Thanh Tai','tai098@gmail.com','0766666666','2006-03-20'),
('Tran Hoang Nguyen',null,'0655555555','2004-11-19'),
('Le Thanh Hieu',null,'0808769542','2005-09-3'),
('Vu Van Thanh','thanh3@gmail.com','0236478919','2007-01-21');

insert into Enrollment(Enrollment_id,Enrollment_date,Payment_methods)
values
('PDK001','2024-07-19','Bank'),
('PDK004','2024-10-10','Cash'),
('PDK001','2024-05-20','Cash'),
('PDK003','2024-08-19','Bank'),
('PDK009','2024-11-9','Bank');

insert into Enrollment_Detail(status,Final_course)
values 
('Dang hoc',9),
('Dang hoc',7),
('Bao Luu',6),
('Dang hoc',8),
('Bao luu',9);

set SQL_SAFE_UPDATES = 0;
update Course 
set Price = Price * 0.9
where GiaoVien = 'Trần Anh';
set SQL_SAFE_UPDATES = 1;


set SQL_SAFE_UPDATES = 0;
delete from Student 
where email is null;
set SQL_SAFE_UPDATES = 1;

select * from Course where Price between 1000000 and 3000000;


