CREATE DATABASE SANTOHS_IT
USE SANTOHS_IT

CREATE TABLE role_table
( role_id INT IDENTITY PRIMARY KEY,
role_name varchar(20) UNIQUE,
role_status varchar(20))


INSERT INTO role_table VALUES ('Admin','Active');

INSERT INTO role_table VALUES ('Manager','Active');

INSERT INTO role_table VALUES ('Empyolee','InActive');

SELECT * FROM role_table


CREATE PROC sp_fetchRole
AS
	BEGIN
	SELECT * FROM role_table
	END