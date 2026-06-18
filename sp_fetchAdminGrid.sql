USE SANTOHS_IT

SELECT * FROM admin_table

ALTER PROC sp_fetchAdminGrid
@name varchar(20)
AS
BEGIN
SELECT * FROM admin_table where admin_name like '%' +@name+ '%';
END

sp_fetchAdminGrid 'Raj'

SELECT * FROM dept_table

CREATE PROC sp_insertDept
    @dept_name   VARCHAR(20),
    @dept_status VARCHAR(20) = 'Active'
AS
BEGIN
    INSERT INTO dept_table (dept_name, dept_status)
    VALUES (@dept_name, @dept_status);

END;

sp_fetcDept


CREATE PROC sp_searchDeptGrid
@name varchar(20)
AS
BEGIN
SELECT * FROM dept_table where dept_name like '%' +@name+ '%';
END
