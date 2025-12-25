SELECT  Year, makedate(Year, 1) AS dt, curdate() AS cur_dt, TIMESTAMPDIFF(YEAR, makedate(Year, 1), curdate()) AS diff_dt
FROM pandemic.infectious_cases;

DELIMITER //
CREATE FUNCTION YearsFromNow(y YEAR)
RETURNS INT
DETERMINISTIC
NO SQL
BEGIN
	DECLARE result INT;
    SET result = Year(Now()) - y;
    RETURN result;
END //
DELIMITER ;

SELECT  Year, makedate(Year, 1) AS dt, curdate() AS cur_dt, TIMESTAMPDIFF(YEAR, makedate(Year, 1), curdate()) AS diff_dt, YearsFromNow(Year)
FROM pandemic.infectious_cases;