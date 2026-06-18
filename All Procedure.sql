USE SANTOHS_IT;
GO

CREATE PROC sp_insertEmployee
    @emp_name           VARCHAR(100),
    @emp_photo          VARCHAR(100),
    @emp_email          VARCHAR(100),
    @emp_contact        VARCHAR(20),
    @emp_dob            DATE,
    @emp_role           VARCHAR(50),
    @emp_dept           VARCHAR(50),        -- Text input to lookup dept_id if needed
    @emp_manager        VARCHAR(100),       -- Text input to lookup manager_id
    @emp_designation    VARCHAR(100),       -- Text input to lookup designation_id
    @emp_status         VARCHAR(20) = 'Active'
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @fetched_designation_id INT;
    DECLARE @fetched_manager_id INT;

    SELECT TOP 1 @fetched_designation_id = designation_id FROM designation_table 
    WHERE designation_name = @emp_designation;
  
    SELECT TOP 1 @fetched_manager_id = m.manager_id  FROM dept_manager m
    INNER JOIN dept_table d ON m.dept_id = d.dept_id
    WHERE d.dept_name = @emp_dept; 

   
    INSERT INTO EMP_LIST_TABLE (
        emp_name,
        emp_photo,
        emp_email,
        emp_contact,
        emp_dob,
        emp_role,
        emp_dept,
        emp_manager,
        emp_designation,
        emp_status,
        emp_designation_id,
        emp_manager_id
    )
    VALUES (
        @emp_name,
        @emp_photo,
        @emp_email,
        @emp_contact,
        @emp_dob,
        @emp_role,
        @emp_dept,
        @emp_manager,
        @emp_designation,
        @emp_status,
        @fetched_designation_id, -- Using fetched ID here
        @fetched_manager_id      -- Using fetched ID here
    );

    PRINT 'Employee record inserted successfully with fetched lookup IDs.';
END;
GO

SELECT * FROM EMP_LIST_TABLE

USE SANTOHS_IT;
GO

ALTER TABLE EMP_LIST_TABLE 
ALTER COLUMN emp_email VARCHAR(100);
GO