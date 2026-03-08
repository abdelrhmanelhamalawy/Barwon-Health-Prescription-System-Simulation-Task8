create database brawoHealth ; 
use brawoHealth 

create table patient 
(
ur_number int  primary key,
name varchar(50) not null,
age int not	null,
phone_number varchar(15) not null,
address varchar(100) not null,
medical_card varchar(20) not null,
	
)
alter table patient
add email varchar(50)
alter table patient
add doctor_id int references doctor(doctor_id) 
alter table patient
alter column medical_card varchar(200) not null 
create table doctor 
(
doctor_id int primary key,
name varchar(50) not null,
email varchar(50) not null,
specialization varchar(50) not null,
phone_number varchar(15) not null,
years_of_experience int not null

)
create  table pharmaceutical_company
(
company_name varchar(50) primary key,
address varchar(100) not null,
phone_number varchar(15) not null
)
create table drugs 
(
trade_name varchar(50) primary key,
strength varchar(20) not null,
name_company varchar(50)  references
  pharmaceutical_company(company_name) ,
)
alter table drugs
alter column strength varchar(200) not null 

create table prescription 
( trade_name varchar(50) not null,
ur_number int not null,
id_doctor int not null,
primary key (trade_name, ur_number, id_doctor),
amount int not null,
date_prescribed date not null,
foreign key (trade_name) references drugs(trade_name),
foreign key (ur_number) references patient(ur_number),
foreign key (id_doctor) references doctor(doctor_id)
)	
--1.SELECT: Retrieve all columns from the Doctor table.
 select* from doctor
--2.ORDER BY: List patients in the Patient table in ascending order of their ages.
 select* from patient
 order by age asc
--3.OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record.
 select* from patient
 order by ur_number
 offset 4 rows
 fetch next 10 rows only
--4.SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
 select top 5* from doctor
--5.SELECT DISTINCT: Get a list of unique address from the Patient table.
 select distinct address from patient
 --6.WHERE: Retrieve patients from the Patient table who are aged 25.
 select* from patient
 where age = 25
 --7.NULL: Retrieve patients from the Patient table whose email is not provided.
 select* from patient
 where email is null
 --8.AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'.
 select* from doctor
 where years_of_experience > 5 and specialization = 'Cardiology'
 --9.IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'.
 select* from doctor
 where specialization in ('Dermatology', 'Oncology')
 --10.LIKE: Retrieve patients from the Patient table whose names start with 'A'.
 select* from patient
 where name like 'A%'
 --11.LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
 select* from doctor
 where name like 'Dr.%'
 --12.Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
 select name as DoctorName, email as DoctorEmail
 from doctor
 --13.Joins: Retrieve all prescriptions with corresponding patient names.
 select p.name as PatientName, pr.trade_name, pr.amount, pr.date_prescribed
 from prescription pr
 join patient p on pr.ur_number = p.ur_number
 --14.GROUP BY: Retrieve the count of patients grouped by their cities.
 select address, count(*) as PatientCount
 from patient
 group by address
 --15.HAVING: Retrieve cities with more than 3 patients.
 select address, count(*) as PatientCount
 from patient
 group by address
 having count(*) > 3
 --16.EXISTS: Retrieve patients who have at least one prescription.
 select* from patient p
 where exists (select 1 from prescription pr where pr.ur_number = p.ur_number)
 --17.UNION: Retrieve a combined list of doctors and patients.
 select name from doctor
 union
 select name from patient
 --18.INSERT: Insert a new doctor into the Doctor table
insert into doctor (doctor_id, name, email, specialization, phone_number, years_of_experience)
values (1, 'Dr. Smith', 'fgnj@yahoo.com', 'Cardiology', '123-456-7890', 10)	
--19.INSERT Multiple Rows: Insert multiple patients into the Patient table.
insert into patient (ur_number, name, age, phone_number, address, medical_card, email, doctor_id)
values 
(1, 'John Doe', 30, '555-1234', '123 Main St', 'MC12345', 'dgdgfgnj@yahoo.com',2),
(2, 'Jane Smith', 25, '555-5678', '456 Elm St', 'MC67890', 'dgdgfgnj@yahoo.com',1),
(3, 'Alice Johnson', 40, '555-9012', '789 Oak St', 'MC54321', 'dgdgfgnj@yahoo.com',1)		

--20.UPDATE: Update the phone number of a doctor.
update doctor
set phone_number = '987-654-3210'
where doctor_id = 1
--21.UPDATE JOIN: Update the city of patients who have a prescription from a specific doctor
update patient
set address = 'New City'
from patient p
join prescription pr on p.ur_number = pr.ur_number
where pr.id_doctor = 1
--22.DELETE: Delete a patient from the Patient table.
delete from patient
where ur_number = 3
--23.Transaction: Insert a new doctor and a patient, ensuring both operations succeed or fail together
begin transaction
begin try
insert into doctor (doctor_id, name, email, specialization, phone_number, years_of_experience)
values (2, 'Dr. Johnson', 'dgdgfgnj@yahoo.com', 'Dermatology', '321-654-0987', 8)
insert into patient (ur_number, name, age, phone_number, address, medical_card, email, doctor_id)
values (4, 'Bob Brown', 35, '555-3456', '321 Pine St', 'MC98765', 'dgdgfgnj@yahoo.com',2)
commit 
end try
begin catch
rollback transaction
end catch







 




	