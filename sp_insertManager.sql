USE SANTOHS_IT;

CREATE PROC sp_insertManager
    @manager_name   VARCHAR(20),
    @manager_status VARCHAR(20) = 'Active',
    @dept_id  INT
AS
BEGIN
   
    IF EXISTS (SELECT 1 FROM dept_table WHERE dept_id = @dept_id)
    BEGIN
        INSERT INTO dept_manager (manager_name, manager_status, dept_id)
        VALUES (@manager_name, @manager_status, @dept_id);
    
    END
END;
