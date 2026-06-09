Task Description	
Consider a simple database  Demo with one tables: Employee Employee Table:

 ● Columns:emp_id (Primary Key), first_name, last_name, age, email 

Task 1: Insert Data Write an SQL INSERT statement to insert data into the Employee table. 

Task 2: Retrieving Data Write an SQL SELECT statement to retrieve the first_name and last_name of all employees from the Employee table. 

Task 3: Filtering Data Write an SQL SELECT statement to retrieve the first_name, last_name, and age of employees who are older than 30 years. 

Task 4: Updating Data Write an SQL UPDATE statement to increase the age of employees by 1 year for all employees older than 2

 Submission: Create an SQL script file containing your solutions for all tasks (queries). Name the file "lab_assignment2.sql" Provide comments above each query to indicate the task number and the query's purpose

mysql> create database demo ;
Query OK, 1 row affected (0.01 sec)

mysql> use demo;
Database changed
mysql> create table employee(
    -> emp_id varchar(10) not null primary key,
    -> first_name varchar(20) not null,
    -> last_name varchar(20) not null,
    -> age int not null,
    -> email_id varchar(30) not null);
Query OK, 0 rows affected (0.04 sec)

mysql> desc employee;
+------------+-------------+------+-----+---------+-------+
| Field      | Type        | Null | Key | Default | Extra |
+------------+-------------+------+-----+---------+-------+
| emp_id     | varchar(10) | NO   | PRI | NULL    |       |
| first_name | varchar(20) | NO   |     | NULL    |       |
| last_name  | varchar(20) | NO   |     | NULL    |       |
| age        | int         | NO   |     | NULL    |       |
| email_id   | varchar(30) | NO   |     | NULL    |       |
+------------+-------------+------+-----+---------+-------+
5 rows in set (0.01 sec)

mysql> select*from employee;
Empty set (0.00 sec)

mysql> insert into employee values(
    -> '0101','Rohit','Nikam',27,'rohit123@gmail.com'),
    -> ('0102','Manish','Hatle',35,'manish234@gmail.com'),
    -> ('0103','Pranay','More',30,'pranay456@gmail.com'),
    -> ('0104','Harshal','shelar',10,'harshal456@gmail.com'),
    -> ('0105','Raj','pandey',20,'rkp456@gmail.com');
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select *from employee;
+--------+------------+-----------+-----+----------------------+
| emp_id | first_name | last_name | age | email_id             |
+--------+------------+-----------+-----+----------------------+
| 0101   | Rohit      | Nikam     |  27 | rohit123@gmail.com   |
| 0102   | Manish     | Hatle     |  35 | manish234@gmail.com  |
| 0103   | Pranay     | More      |  30 | pranay456@gmail.com  |
| 0104   | Harshal    | shelar    |  10 | harshal456@gmail.com |
| 0105   | Raj        | pandey    |  20 | rkp456@gmail.com     |
+--------+------------+-----------+-----+----------------------+
5 rows in set (0.00 sec)

mysql> select first_name , last_name from employee;
+------------+-----------+
| first_name | last_name |
+------------+-----------+
| Rohit      | Nikam     |
| Manish     | Hatle     |
| Pranay     | More      |
| Harshal    | shelar    |
| Raj        | pandey    |
+------------+-----------+
5 rows in set (0.00 sec)

mysql> select first_name , last_name,age from employee where age>30;
+------------+-----------+-----+
| first_name | last_name | age |
+------------+-----------+-----+
| Manish     | Hatle     |  35 |
+------------+-----------+-----+
1 row in set (0.00 sec)

mysql> update employee set age=age+1 where age>25;
Query OK, 3 rows affected (0.00 sec)
Rows matched: 3  Changed: 3  Warnings: 0

mysql> select*from employee;
+--------+------------+-----------+-----+----------------------+
| emp_id | first_name | last_name | age | email_id             |
+--------+------------+-----------+-----+----------------------+
| 0101   | Rohit      | Nikam     |  28 | rohit123@gmail.com   |
| 0102   | Manish     | Hatle     |  36 | manish234@gmail.com  |
| 0103   | Pranay     | More      |  31 | pranay456@gmail.com  |
| 0104   | Harshal    | shelar    |  10 | harshal456@gmail.com |
| 0105   | Raj        | pandey    |  20 | rkp456@gmail.com     |
+--------+------------+-----------+-----+----------------------+
5 rows in set (0.00 sec)

mysql>