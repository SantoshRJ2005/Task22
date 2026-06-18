CREATE PROCEDURE sp_InsertCandidate
    @name VARCHAR(50),
    @email VARCHAR(100),
    @contact VARCHAR(20),
    @dob DATE,
    @path NVARCHAR(500),
    @stream VARCHAR(20),
    @type VARCHAR(20),
    @c_ctc DECIMAL(9,2),
    @e_ctc DECIMAL(10,2),
    @notice INT
AS
BEGIN
    -- Condition 1: If the candidate is a Fresher
    IF @type = 'Fresher'
    BEGIN
        INSERT INTO candidates_Data 
            (name, email, contact_number, date_of_birth, attachment_path, stream_selected, applicant_type, current_ctc, expected_ctc, notice_period_days)
        VALUES 
            (@name, @email, @contact, @dob, @path, @stream, @type, NULL, NULL, NULL);
    END
    
    -- Condition 2: Otherwise (If they are Experienced)
    ELSE
    BEGIN
        INSERT INTO candidates_Data 
            (name, email, contact_number, date_of_birth, attachment_path, stream_selected, applicant_type, current_ctc, expected_ctc, notice_period_days)
        VALUES 
            (@name, @email, @contact, @dob, @path, @stream, @type, @c_ctc, @e_ctc, @notice);
    END
END;


SELECT * FROM candidates_Data