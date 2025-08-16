--create table--
--1.Region Table--
create table regions(region_id int primary key,region_name varchar(30)not null);

--Insert values--
insert into regions values(1,'Arctic Region');
insert into regions values(2, 'Baltic States');
insert into regions values(3, 'Caucasus');
insert into regions values(4, 'Scandinavia');
insert into regions values(5, 'Iberian Peninsula');
insert into regions values(6, 'Balkans');
insert into regions values(7, 'Benelux');
insert into regions values(8, 'Horn of Africa');
insert into regions values(9, 'Maghreb');
insert into regions values(10, 'Great Lakes Region');
insert into regions values(11, 'Levant');
insert into regions values(12, 'Andean Region');
insert into regions values(13, 'Amazon Basin');
insert into regions values(14, 'Indochina');
insert into regions values(15, 'Malay Archipelago');
insert into regions values(16, 'Pacific Islands');
insert into regions values(17, 'Melanesia');
insert into regions values(18, 'Micronesia');
insert into regions values(19, 'Polynesia');
insert into regions values(20, 'Himalayan Region');

--select table--
select * from regions

--2.Countries Table--
create table countries(country_id int primary key,country_name varchar(30) not null,region_id int,foreign key(region_id) references regions(region_id));

--Insert Values--
insert into countries values(1, 'United States',1);
insert into countries values(2, 'Canada',11);
insert into countries values(3, 'Brazil',6);
insert into countries values(4, 'Argentina',2);
insert into countries values(5, 'Germany',3);
insert into countries values(6, 'France',8);
insert into countries values(7, 'China',4);
insert into countries values(8, 'Japan',9);
insert into countries values(9, 'Nigeria',5);
insert into countries values(10, 'South Africa',16);
insert into countries values(11, 'Australia',17);
insert into countries values(12, 'New Zealand',6)
insert into countries values(13, 'Saudi Arabia',19);
insert into countries values(14, 'Mexico',9);
insert into countries values(15, 'Cuba',15);
insert into countries values(16, 'Sweden', 11);
insert into countries values(17, 'Italy', 1);
insert into countries values(18, 'Poland', 3);
insert into countries values(19, 'Spain', 15);
insert into countries values(20, 'Thailand', 10);

--Select Table--
select * from countries

--3.Locations Table--
create table locations(location_id int primary key,street_address varchar(30) not null,postal_code int,check(postal_code>0),city varchar(30),state_province
varchar(30) not null,country_id int,foreign key (country_id) references countries(country_id));

--Insert Values--
insert into locations values(1, '123 Main St', 10001, 'New York', 'NY', 1);
insert into locations values(2, '456 Maple Ave', 20001, 'Washington', 'DC', 1);
insert into locations values(3, '789 Elm St', 90210, 'Los Angeles', 'CA', 4);
insert into locations values(4, '1010 Bloor St', 37483, 'Toronto', 'Ontario', 2);
insert into locations values(5, '111 King St', 47463, 'Toronto', 'Ontario', 6);
insert into locations values(6, '500 Avenida Brasil', 01310, 'São Paulo', 'SP', 3);
insert into locations values(7, '321 Calle 9', 1425, 'Buenos Aires', 'Buenos Aires', 14);
insert into locations values(8, '12 Unter den Linden', 10117, 'Berlin', 'Berlin', 5);
insert into locations values(9, '77 Champs-Élysées', 75008, 'Paris', 'Île-de-France', 16);
insert into locations values(10, '88 Nanjing Rd', 200001, 'Shanghai', 'Shanghai', 7);
insert into locations values(11, '1-1 Marunouchi', 1000005, 'Tokyo', 'Tokyo', 18);
insert into locations values(12, '23 Lekki Road', 101233, 'Lagos', 'Lagos', 9);
insert into locations values(13, '56 Long St', 8001, 'Cape Town', 'Western Cape', 10);
insert into locations values(14, '33 George St', 2000, 'Sydney', 'New South Wales', 11);
insert into locations values(15, '21 Queen St', 6011, 'Wellington', 'Wellington', 12);
insert into locations values(16, '14 Olaya St', 12213, 'Riyadh', 'Riyadh Province', 11);
insert into locations values(17, '18 Reforma Ave', 06500, 'Mexico City', 'CDMX', 14);
insert into locations values(18, '9 Calle Real', 10400, 'Havana', 'La Habana', 1);
insert into locations values(19, '22 Drottninggatan', 11151, 'Stockholm', 'Stockholm', 16);
insert into locations values(20, '5 Via Roma', 00100, 'Rome', 'Lazio', 18);

--Select Table--
select * from locations

--4.Departments Table--
create table departments(department_id int primary key,department_name varchar(30) not null,manager_id int,location_id int,foreign key(location_id) 
references locations(location_id));

--Insert Values--
insert into departments values(1, 'Human Resources', 101, 1);
insert into departments values(2, 'Finance', 102, 2);
insert into departments values(3, 'Marketing', 103, 3);
insert into departments values(4, 'IT Support', 104, 4);
insert into departments values(5, 'Sales', 105, 5);
insert into departments values(6, 'Customer Service', 106, 6);
insert into departments values(7, 'Legal', 107, 7);
insert into departments values(8, 'Research', 108, 8);
insert into departments values(9, 'Engineering', 109, 9);
insert into departments values(10, 'Administration', 110, 10);
insert into departments values(11, 'Logistics', 111, 11);
insert into departments values(12, 'Procurement', 112, 12);
insert into departments values(13, 'Training', 113, 13);
insert into departments values(14, 'Quality Assurance', 114, 14);
insert into departments values(15, 'Security', 115, 15);
insert into departments values(16, 'Product Management', 116, 16);
insert into departments values(17, 'Public Relations', 117, 17);
insert into departments values(18, 'Design', 118, 18);
insert into departments values(19, 'Compliance', 119, 19);
insert into departments values(20, 'Strategy', 120, 20);

--select Table--
select * from departments

--5.jobs Table--
create table jobs(job_id int primary key,job_title varchar(30) not null,min_salary float,max_salary float);

--insert values--
insert into jobs values(1, 'Software Engineer', 60000, 120000);
insert into jobs values(2, 'Data Analyst', 50000, 95000);
insert into jobs values(3, 'Project Manager', 70000, 130000);
insert into jobs values(4, 'HR Manager', 55000, 100000);
insert into jobs values(5, 'Financial Analyst', 60000, 110000);
insert into jobs values(6, 'Marketing Specialist', 45000, 90000);
insert into jobs values(7, 'Sales Representative', 40000, 85000);
insert into jobs values(8, 'Customer Support', 35000, 70000);
insert into jobs values(9, 'QA Engineer', 50000, 95000);
insert into jobs values(10, 'Product Manager', 75000, 140000);
insert into jobs values(11, 'UX Designer', 55000, 105000);
insert into jobs values(12, 'Database Administrator', 65000, 120000);
insert into jobs values(13, 'Network Engineer', 60000, 115000);
insert into jobs values(14, 'IT Technician', 40000, 80000);
insert into jobs values(15, 'Legal Advisor', 70000, 130000);
insert into jobs values(16, 'Research Scientist', 65000, 125000);
insert into jobs values(17, 'Training Coordinator', 45000, 85000);
insert into jobs values(18, 'Operations Manager', 60000, 110000);
insert into jobs values(19, 'Security Analyst', 55000, 105000);
insert into jobs values(20, 'Graphic Designer', 40000, 85000);

--select table--
select * from jobs

--6.employee table--
create table employee_ds(employee_id int primary key,first_name varchar(20) not null,last_name varchar(20) not null,email varchar(20)not null,
phone_number int,unique(phone_number),hire_date date,job_id int,salary float,commisson_pct float,manager_id int,department_id int,foreign key(job_id)
references jobs(job_id),foreign key(department_id)references departments(department_id));

--insert values--
insert into employee_ds values(1, 'John', 'Doe', 'jdoe@example.com', 1345361, '15-01-2020', 1, 75000, 0.05, 5, 1);
insert into employee_ds values(2, 'Jane', 'Smith', 'jsmith@example.com', 134602, '03-10-2019', 2, 68000, 0.04, 1, 2);
insert into employee_ds values(3, 'Alice', 'Johnson', 'alicej@example.com', 1034343, '06-01-2021', 3, 82000, 0.03, 1, 3);
insert into employee_ds values(4, 'Bob', 'Brown', 'bbrown@example.com', 1034644, '07-02-2012', 4, 60000, 0.00, 2, 4);
insert into employee_ds values(5, 'Charlie', 'Lee', 'clee@example.com', 134635, '05-11-2022', 5, 72000, 0.02, 3, 5);
insert into employee_ds values(6, 'Diana', 'Wong', 'dwong@example.com', 13464336, '11-01-2020', 6, 58000, 0.01, 2, 6);
insert into employee_ds values(7, 'Ethan', 'Clark', 'eclark@example.com', 1344507, '22-04-2019', 7, 64000, 0.03, 4, 4);
insert into employee_ds values(8, 'Fiona', 'Davis', 'fdavis@example.com', 1046348, '01-02-2023', 8, 50000, 0.00, 3, 18);
insert into employee_ds values(9, 'George', 'Miller', 'gmiller@example.com', 10352349, '12-12-2017', 9, 69000, 0.02, 1, 9);
insert into employee_ds values(10, 'Hannah', 'Wilson', 'hwilson@example.com', 1054545, '11-06-2020', 10, 88000, 0.05, 2, 10);
insert into employee_ds values(11, 'Ivan', 'Martinez', 'imartin@example.com', 25650189, '09-08-2021', 11, 63000, 0.01, 4, 11);
insert into employee_ds values(12, 'Jenna', 'Lopez', 'jlopez@example.com', 14514512, '03-05-2022', 12, 71000, 0.02, 5, 12);
insert into employee_ds values(13, 'Kevin', 'Nguyen', 'knguyen@example.com', 1452413, '03-03-2016', 13, 78000, 0.03, 2, 13);
insert into employee_ds values(14, 'Laura', 'Patel', 'lpatel@example.com', 1451414, '11-01-2020', 14, 60000, 0.01, 1, 14);
insert into employee_ds values(15, 'Mike', 'Young', 'myoung@example.com', 1452115, '06-01-2021', 15, 86000, 0.04, 6, 15);
insert into employee_ds values(16, 'Nina', 'Garcia', 'naina@example.com', 1455116, '01-01-2021', 16, 65000, 0.03, 7, 16);
insert into employee_ds values(17, 'Oscar', 'Kim', 'okim@example.com', 1455117, '11-01-2020', 17, 57000, 0.01, 8, 17);
insert into employee_ds values(18, 'Paula', 'Singh', 'psingh@example.com', 14521418, '06-01-2021', 18, 79000, 0.02, 9, 18);
insert into employee_ds values(19, 'Ravi', 'Chen', 'rchen@example.com', 145519, '06-01-2021', 19, 68000, 0.03, 10, 19);
insert into employee_ds values(20, 'Sara', 'Omar', 'somar@example.com', 14552112, '06-01-2021', 20, 72000, 0.02, 11, 20);

--select table--
select * from employee_ds

--7.job_history--
create table job_history(employee_id int,start_date date,end_date date,job_id int,department_id int,foreign key(employee_id) references employee_ds(employee_id),
foreign key(job_id) references jobs(job_id),foreign key (department_id)references departments(department_id));

--insert values--
insert into job_history values(1, '01-03-2021', '11-11-2025', 4, 11);
insert into job_history values(2, '11-03-2003', '11-02-2020', 2, 14); 
insert into job_history values(3, '17-04-2011', '01-04-2022', 9, 2);
insert into job_history values(4, '01-03-2001', '04-11-2015', 10, 3);
insert into job_history values(5, '01-03-2009', '11-02-2022', 1, 4);
insert into job_history values(6, '01-11-2011', '17-03-2025', 2, 5);
insert into job_history values(7, '01-03-2021', '11-11-2022', 3, 6);
insert into job_history values(8, '01-05-2014', '11-07-2025', 4, 7);
insert into job_history values(9, '01-03-2021', '17-09-2022', 5, 8);
insert into job_history values(10, '01-08-2016', '11-11-2020', 14, 9);
insert into job_history values(11, '01-03-2021', '14-03-2022', 15, 10);
insert into job_history values(12, '01-07-2019', '11-11-2022', 17, 16);
insert into job_history values(13, '01-03-2021', '11-11-2025', 19, 18);
insert into job_history values(14, '01-01-2021', '11-04-2022', 16, 15);
insert into job_history values(15, '01-03-2016', '22-11-2020', 15, 17);
insert into job_history values(16, '01-09-2021', '21-11-2022', 8, 19);
insert into job_history values(17, '01-03-2013', '11-02-2021', 9, 14);
insert into job_history values(18, '01-11-2015', '27-11-2020', 10, 16);
insert into job_history values(19, '01-03-2021', '11-05-2022', 12, 13);
insert into job_history values(20, '01-12-2017', '11-11-2021', 11, 17);

--select table--
select * from job_history

--select all tables--
select * from regions;
select * from countries;
select * from locations;
select * from departments;
select * from jobs;
select * from employee_ds;
select * from job_history

--Business Questions--
--1.What is each employee's department?
select e1.first_name||' '||last_name as Full_name,d1.department_name from employee_ds e1 join departments d1 on e1.department_id=d1.department_id;

--2.Get all the managers and employees who manage it.
select distinct m.employee_id as maneger_id,m.first_name as manager_first_name,e.employee_id as employee_id,e.first_name as employee_name
from employee_ds e join employee_ds m on e.manager_id=m.employee_id;

--4.How many employees does each manager manage?
select m.employee_id as maneger_id,m.first_name ,count(e.employee_id) as Total_count from employee_ds m join employee_ds e on e.manager_id=m.employee_id group by m.employee_id,m.first_name;

--5.How many employees are there in each job title?
select j.job_title,count(e.employee_id) as Total_count from jobs j join employee_ds e on j.job_id=e.job_id group by j.job_title;

--6.Compare employee salaries with the salaries set by the company.
select e.employee_id,e.first_name,e.last_name,salary,j.min_salary,j.max_salary from employee_ds e join jobs j on e.job_id=j.job_id;

--7.Who are the employees who were promoted?
select  jh.employee_id,e.first_name from job_history jh join employee_ds e on jh.employee_id=e.employee_id group by jh.employee_id,e.first_name having count( jh.job_id)>1;

--8.Get information about the number of employees and salary in each department.
select d.department_name,count(e.employee_id) as total_count ,avg(e.salary) as Avg_Sal,sum(e.salary) as Total_sal from departments d left join employee_ds e on d.department_id=e.department_id group by d.department_name;

--9.How many employees are there in each city and what is their average salary?
select l.city,count(e.employee_id) as total_count,avg(e.salary) as avg_sal from locations l join departments d on l.location_id=d.location_id join employee_ds e on d.department_id=e.department_id group by l.city;

--10.What is the turnover rate per manager?


