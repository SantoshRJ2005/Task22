CREATE TABLE admin_table
( admin_id INT IDENTITY PRIMARY KEY,
admin_name varchar(20) UNIQUE,
admin_status varchar(20),
)
USE SANTOHS_IT;
GO

CREATE PROC sp_insertAdmin
    @admin_name   VARCHAR(20),
    @admin_status VARCHAR(20) = 'Active'
AS
BEGIN
    INSERT INTO admin_table (admin_name, admin_status)
    VALUES (@admin_name, @admin_status);

END;
GO

SELECT * FROM ADMIN_TABLE

INSERT INTO admin_table (admin_name, admin_status) 
VALUES 
    ('Alice_Admin', 'Active'),
    ('Bob_Admin', 'Inactive'),
    ('Charlie_Admin', 'Active'),
    ('Diana_Admin', 'Pending'),
    ('Evan_Admin', 'Active');

CREATE PROC sp_fetchADmin
AS
BEGIN
SELECT * FROM admin_table
END