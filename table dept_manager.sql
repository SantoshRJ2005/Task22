
CREATE TABLE dept_manager
( manager_id INT IDENTITY PRIMARY KEY,
manager_name varchar(20) UNIQUE,
manager_status varchar(20),
dept_id int ,
)


INSERT INTO dept_table VALUES ('IT','Active');

INSERT INTO dept_table VALUES ('Finance','Active');

INSERT INTO dept_table VALUES ('Marketing','InActive');

SELECT * FROM dept_manager


CREATE PROC sp_fetcDept
AS
	BEGIN
	SELECT * FROM dept_table
	END

	SELECT * FROM role_tables

	CREATE TABLE 