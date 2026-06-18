CREATE PROCEDURE sp_fetchDesignation
@dept_name VARCHAR(20)
AS
BEGIN
    SELECT des.designation_id, des.designation_name 
    FROM designation_table des
    INNER JOIN dept_table d ON des.dept_id = d.dept_id
    WHERE d.dept_name = @dept_name AND des.designation_status = 'Active';
END;

SELECT * FROM  dept_table