CREATE DATABASE SANTOHS_IT

CREATE TABLE dept_manager (
    manager_id INT IDENTITY(1,1) PRIMARY KEY,
    manager_name VARCHAR(20) UNIQUE,
    manager_status VARCHAR(20),
    dept_id INT,
    CONSTRAINT cns_manager FOREIGN KEY (dept_id) 
    REFERENCES dept_table(dept_id)
);


INSERT INTO dept_manager VALUES ('santosh','Active',1);

INSERT INTO dept_manager VALUES ('Radha','Active',1);

INSERT INTO dept_manager VALUES ('Sonu','Active',2);

SELECT * FROM dept_manager

SELECT * FROM dept_manager

CREATE  PROC sp_fetchManager
@dept_name varchar(20)
AS
	BEGIN

	SELECT m.* , d.* FROM  dept_manager m 
    INNER JOIN dept_table d 
    on m.dept_id= d.dept_id
    where d.dept_name = @dept_name and manager_status ='Active' ;

	END

USE SANTOHS_IT;
GO
SELECT * FROM dept_manager;
