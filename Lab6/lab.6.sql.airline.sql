USE airline;

-- 6.1: Ідентифікатор, повне ім'я та email співробітника Beyond Air (рядкові функції)
SELECT
    LPAD(employee_id,5,'0') as 'Employee ID',
    CONCAT_WS(" ",last_name, first_name) as 'Full name',
    -- CONCAT_WS(" ",last_name, first_name, position) as 'Full name with Position',
    CONCAT(LOWER(first_name),".",LOWER(last_name),"@beyondair.com" ) as 'email'
FROM
    employee;
    
    -- 6.2: Працівник Beyond Air, дата найму та стаж роботи (функції дати)
SELECT
    first_name 'First name',
    last_name 'Last name',
    DATE_FORMAT(employment_date, "%d %M %Y") AS 'Date of hiring',
    -- MySQL DATEDIFF() returns the number of days between two dates or datetimes.
    FORMAT(DATEDIFF(CURDATE(),employment_date)/365.22,1) 'Length of service',
    -- MySQL the TIMESTAMPDIFF() returns a value after subtracting a datetime expression from another.
    TIMESTAMPDIFF(YEAR,employment_date,CURDATE()) AS 'Years of service'
FROM
    employee;
    
    -- 6.3 (звіт 1): Кількість усіх працівників Beyond Air і тих, хто отримав премію
SELECT
     'Count of All employees'
     AS 'Bonus eligible',
    COUNT(*) 'Count of employees'
FROM employee
UNION
SELECT
    'Count of employees who received bonus'
    AS 'Bonus eligible',
    COUNT(*) 'Count of employees'
FROM
    employee
WHERE
    bonus IS NOT NULL;

-- 6.3 (звіт 2): Найнижча і найвища зарплата, середня премія в Beyond Air
SELECT
    MIN(rate) 'Lowest salary',
    MAX(rate) 'Highest salary',
    FORMAT(AVG(bonus),2)
    AS 'Average Bonus by Employee',
    FORMAT(SUM(bonus) / COUNT(*),2)
    AS 'Average Bonus by Company'
FROM employee;

-- 6.4 (1): Кількість авіакомпаній групи та кількість міст зі штаб-квартирами
SELECT
    COUNT(*) AS
    'Count of Airlines',
    COUNT(DISTINCT headquarters_city) AS
    'Count of headquarters
    cities'
FROM airline;

-- 6.4 (2): Кількість працівників за посадами
SELECT
    position As
    'Position',
    COUNT(*) AS
    'Count Employee
    by Position'
FROM employee
GROUP BY position;

-- 6.4 (3): Кількість працівників у кожній авіакомпанії
SELECT
    airline_id AS
    'Airline id',
    COUNT(*) AS
    'Count of employees
    by Airline'
FROM employee
GROUP BY airline_id;

-- 6.4 (4): Кількість працівників за посадами в кожній авіакомпанії
SELECT
    airline_id AS
    'Airline id',
    position As
    'Position',
    COUNT(*) AS
    'Count of employees
    by Position
    for each Airline'
FROM employee
GROUP BY airline_id, position
ORDER BY COUNT(*) DESC;

-- 6.5 (1): Посади в авіакомпаніях, де працює більше одного співробітника
SELECT
    airline_id,
    position,
    COUNT(*) AS 'Count Employee'
FROM
    employee
GROUP BY
    airline_id, position
HAVING
    COUNT(*) > 1;

-- 6.5 (2): Авіакомпанії й посади, в яких працює лише один співробітник з Варшави
SELECT
    a.airline_name,
    position,
    COUNT(*) 'Count Employee by Position'
FROM
    employee e
JOIN
    airline a
ON
    e.airline_id = a.airline_id
WHERE
    headquarters_city = 'WARSAW'
GROUP BY
    position, a.airline_id
HAVING
    COUNT(*) = 1
ORDER BY a.airline_name;

-- 6.5 (3): Авіакомпанії, співробітники та їхні посади, які продали більше 10 квитків
SELECT
    a.airline_name,
    last_name,
    first_name,
    position,
    COUNT(ticket_id) 'Employee by Sales'
FROM
    airline a
JOIN
    employee e
ON
    a.airline_id = e.airline_id
JOIN
    ticket t
ON
     e.employee_id = t.employee_id
GROUP BY
    t.employee_id
HAVING
    COUNT(ticket_id) > 10
ORDER BY COUNT(ticket_id) DESC;