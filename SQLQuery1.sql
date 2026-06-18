USE SANTOSH_FIRST;

CREATE TABLE EMP_LIST_TABLE(
emp_id int identity primary key,
emp_name varchar(20),
emp_photo varchar(20),
emp_email varchar(20),
emp_contact varchar(20),
emp_dob varchar(20),
emp_role varchar(20),
emp_dept varchar(20),
emp_manager varchar(20),
emp_designation varchar(20),
emp_status varchar(20),
emp_designation_id int,
emp_manager_id int)

SELECT * FROM designation_table

-- 1. Add Foreign Key for emp_designation_id
ALTER TABLE EMP_LIST_TABLE
ADD CONSTRAINT FK_Emp_Designation
FOREIGN KEY (emp_designation_id) 
REFERENCES DESIGNATION_TABLE(designation_id);

-- 2. Add Foreign Key for emp_manager_id (Self-referencing or External Table)
-- If the manager is another employee in the same table:
ALTER TABLE EMP_LIST_TABLE
ADD CONSTRAINT FK_Emp_Manager
FOREIGN KEY (emp_manager_id) 
REFERENCES EMP_LIST_TABLE(emp_id);