CREATE TABLE designation_table (
    designation_id INT IDENTITY(1,1) PRIMARY KEY,
    designation_name VARCHAR(50) UNIQUE NOT NULL,
    designation_status VARCHAR(20) DEFAULT 'Active',
    dept_id INT,
    
    -- Adding the foreign key constraint
    CONSTRAINT cns_designation_dept FOREIGN KEY (dept_id) 
    REFERENCES dept_table(dept_id)
);

-- Assumes dept_id 1 is 'IT' and dept_id 2 is 'HR' based on previous context
INSERT INTO designation_table (designation_name, designation_status, dept_id) 
VALUES 
('Software Engineer', 'Active', 1),
('System Administrator', 'Active', 1),
('QA Analyst', 'Active', 1),
('HR Recruiter', 'Active', 2),
('Payroll Specialist', 'Active', 2);

CREATE PROC sp_fetchDesination
@dept_name varchar(20)
AS 
BEGIN

SELECT 
    des.designation_id, 
    des.designation_name, 
    des.designation_status, 
    d.dept_name 
FROM designation_table des
INNER JOIN dept_table d ON des.dept_id = d.dept_id
where  d.dept_name = 'IT'
END