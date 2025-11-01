CREATE FUNCTION calculateAge(@dob DATE) 
RETURNS INT
AS
BEGIN
    DECLARE @age INT;

    -- Defensive check: return -1 if input is NULL or in the future
    IF @dob IS NULL OR @dob > GETDATE()
        RETURN -1;

    SET @age = DATEDIFF(YEAR, @dob, GETDATE());

    -- Adjust if birthday hasn't occurred yet this year
    IF (MONTH(@dob) > MONTH(GETDATE())) 
        OR (MONTH(@dob) = MONTH(GETDATE()) AND DAY(@dob) > DAY(GETDATE()))
    BEGIN
        SET @age = @age - 1;
    END

    RETURN @age;
END

CREATE FUNCTION getTotalBill(@patientId INT)
RETURNS decimal(10,2)
AS
BEGIN
	DECLARE @total_bill decimal(10,2)
	SELECT @total_bill = SUM(amount)FROM Billing
	WHERE p_id =  @patientId 
	GROUP BY  p_id;
	
	RETURN @total_bill
END

CREATE FUNCTION getDoctorLoad(@doctorId INT)
RETURNS INT
AS
BEGIN
	DECLARE @numb_of_active_appointments INT
	SELECT @numb_of_active_appointments = COUNT(*) FROM Appointments
	WHERE doctor_id = @doctorId and status=1 --1 is active appointment 0 not active so
	
	RETURN @numb_of_active_appointments;
END



