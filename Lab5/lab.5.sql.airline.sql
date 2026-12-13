USE airline;

-- 5.1: Список керівників групи (Group CEO, Airline Director, Chief Pilot) з перейменованими стовпцями (псевдоніми AS)
SELECT
    employee_id "Manager ID",
    last_name "Manager Last Name",
    first_name 'Manager First Name',
    position 'Manager Title',
    employment_date AS 'Manager Hire Date'
FROM
    employee AS Managers
WHERE
    position IN ('Group CEO', 'Airline Director', 'Chief Pilot');
    
    -- 5.2: Список працівників та їхніх керівників (self join - таблиця employee з'єднується сама з собою: e - працівник, m - його керівник)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.employment_date AS 'Employee Hire Date',
    e.manager_id "Employee Manager ID",
    m.employee_id "Manager ID",
    m.last_name "Manager Last Name",
    m.first_name 'Manager First Name',
    m.position 'Manager Title',
    m.employment_date AS 'Manager Hire Date'
FROM
    employee AS e,
    employee AS m
WHERE
    e.manager_id = m.employee_id;
    
    -- 5.3: Список працівників та назви їхніх авіакомпаній (equijoin - таблиці перелічено через кому у FROM, а зв'язок задано знаком = у WHERE)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    e.airline_id "Employee Airline ID",
    a.airline_id "Airline ID",
    a.airline_name "Airline name"
FROM
    employee AS e,
    airline AS a
WHERE
    e.airline_id = a.airline_id;
    
    -- 5.4: Працівники, які продавали квитки (INNER JOIN ... ON - умову з'єднання прописано повністю)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    t.employee_id "Ticket Employee ID",
    t.ticket_id 'Ticket',
    t.transaction_moment 'Transaction moment'
FROM
    employee AS e
JOIN
    ticket AS t
ON
    e.employee_id = t.employee_id
ORDER BY
    t.transaction_moment;

-- 5.4 (варіант 2): те саме через JOIN ... USING - коротший запис, можливий, коли стовпець в обох таблицях називається однаково
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    t.employee_id "Ticket Employee ID",
    t.ticket_id 'Ticket',
    t.transaction_moment 'Transaction moment'
FROM
    employee AS e
JOIN
    ticket AS t
USING (employee_id)
ORDER BY
    t.transaction_moment;
    
    -- 5.5: Працівники, які продавали квитки (NATURAL JOIN - результат той самий, що в 5.4, але умову з'єднання не прописуємо: MySQL сам з'єднує таблиці за стовпцями з однаковою назвою, тут employee_id)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    t.employee_id "Ticket Employee ID",
    t.ticket_id 'Ticket',
    t.transaction_moment 'Transaction moment'
FROM
    employee AS e
NATURAL JOIN
    ticket AS t
ORDER BY
    t.transaction_moment;
    
    -- 5.6: Працівники, які продавали квитки, та пасажири (JOIN трьох таблиць: employee і ticket з'єднуються через NATURAL JOIN, а customer приєднується через USING (customer_id), бо в employee і customer є однакові стовпці first_name і last_name, і NATURAL JOIN помилково з'єднав би і за ними)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    t.employee_id "Ticket Employee ID",
    t.ticket_id 'Ticket',
    t.customer_id 'Ticket Customer ID',
    t.transaction_moment 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    employee AS e
NATURAL JOIN
    ticket AS t
JOIN
    customer AS c
USING (customer_id)
ORDER BY
    t.transaction_moment;
    
    -- 5.7: Квитки, куплені онлайн без касира (LEFT JOIN - залишає всі квитки, навіть ті, для яких немає працівника; WHERE employee_id IS NULL відбирає саме такі квитки)
SELECT
    e.employee_id "Employee ID",
    e.last_name "Employee Last Name",
    e.first_name 'Employee First Name',
    e.position 'Employee Title',
    t.ticket_id 'Ticket',
    t.employee_id 'Ticket Employee ID',
    t.transaction_moment 'Transaction moment',
    c.customer_id 'Customer ID',
    c.last_name 'Customer Last Name',
    c.first_name 'Customer First Name'
FROM
    ticket AS t
JOIN
    customer AS c
USING (customer_id)
LEFT JOIN
    employee AS e
USING (employee_id)
WHERE employee_id IS NULL
ORDER BY
    t.transaction_moment;
    
    -- 5.8: Організаційна структура групи Beyond Air (RIGHT JOIN - залишає всіх працівників, навіть без авіакомпанії; LEFT JOIN - залишає всіх працівників, навіть без керівника)
SELECT
-- Employee as e
    e.employee_id 'Employee id',
    e.last_name 'Employee Last Name',
    e.first_name 'Employee First Name',
    e.position 'Employee position',
    e.manager_id 'Employee Manager Id',
    e.airline_id 'Employee airline_id',
-- Manager as m
    m.employee_id 'Manager ID',
    m.last_name 'Manager Last Name',
    m.first_name 'Manager First Name',
    m.position 'Manager position',
    m.airline_id 'Manager Airline Id',
-- airline
    a.airline_id 'Airline ID',
    a.airline_name 'Airline Name',
    a.headquarters_city 'Airline Headquarters City'
FROM
    airline AS a
RIGHT JOIN
    employee AS e
ON
    e.airline_id = a.airline_id
LEFT JOIN
    employee AS m
ON e.manager_id = m.employee_id;

-- 5.9: Працівники, які літають в екіпажі / працюють на землі (UNION - об'єднує результати двох SELECT в одну таблицю, розміщуючи рядки один під одним)
SELECT
    employee_id,
    first_name,
    last_name,
    position,
    'Flight Crew' as Responsibility
FROM
    employee
WHERE
    position IN ('Chief Pilot', 'Captain', 'First Officer', 'Purser', 'Flight Attendant')
UNION
SELECT
    employee_id,
    first_name,
    last_name,
    position, 'Ground Staff'
FROM
    employee
WHERE
    position NOT IN ('Chief Pilot', 'Captain', 'First Officer', 'Purser', 'Flight Attendant')
ORDER BY last_name;