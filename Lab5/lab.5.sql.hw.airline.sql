USE airline;

-- ДЗ 1 (метод 1): Усі продані квитки з рейсом, авіакомпанією та пасажиром (equijoin - таблиці через кому у FROM, зв'язки задано у WHERE)
SELECT
    ticket.ticket_id AS 'Ticket ID',
    airline.airline_name AS 'Airline',
    flight.flight_number AS 'Flight number',
    flight.departure_city AS 'From',
    flight.arrival_city AS 'To',
    flight.departure_time AS 'Departure time',
    ticket.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Passenger last name',
    customer.first_name AS 'Passenger first name'
FROM
    ticket,
    flight,
    airplane,
    airline,
    customer
WHERE
    ticket.flight_id = flight.flight_id
    AND flight.airplane_id = airplane.airplane_id
    AND airplane.airline_id = airline.airline_id
    AND ticket.customer_id = customer.customer_id
ORDER BY
    ticket.ticket_id;

-- ДЗ 1 (метод 2): те саме через INNER JOIN ... ON - кожне з'єднання з умовою записано окремо
SELECT
    ticket.ticket_id AS 'Ticket ID',
    airline.airline_name AS 'Airline',
    flight.flight_number AS 'Flight number',
    flight.departure_city AS 'From',
    flight.arrival_city AS 'To',
    flight.departure_time AS 'Departure time',
    ticket.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Passenger last name',
    customer.first_name AS 'Passenger first name'
FROM
    ticket
JOIN
    flight ON ticket.flight_id = flight.flight_id
JOIN
    airplane ON flight.airplane_id = airplane.airplane_id
JOIN
    airline ON airplane.airline_id = airline.airline_id
JOIN
    customer ON ticket.customer_id = customer.customer_id
ORDER BY
    ticket.ticket_id;

-- ДЗ 1 (метод 3): те саме через JOIN ... USING - коротший запис, бо стовпці зв'язку в таблицях називаються однаково
SELECT
    ticket.ticket_id AS 'Ticket ID',
    airline.airline_name AS 'Airline',
    flight.flight_number AS 'Flight number',
    flight.departure_city AS 'From',
    flight.arrival_city AS 'To',
    flight.departure_time AS 'Departure time',
    ticket.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Passenger last name',
    customer.first_name AS 'Passenger first name'
FROM
    ticket
JOIN
    flight USING (flight_id)
JOIN
    airplane USING (airplane_id)
JOIN
    airline USING (airline_id)
JOIN
    customer USING (customer_id)
ORDER BY
    ticket.ticket_id;

-- ДЗ 1 (метод 4): те саме через NATURAL JOIN - MySQL сам з'єднує таблиці за стовпцями з однаковою назвою (flight_id, airplane_id, airline_id, customer_id)
SELECT
    ticket.ticket_id AS 'Ticket ID',
    airline.airline_name AS 'Airline',
    flight.flight_number AS 'Flight number',
    flight.departure_city AS 'From',
    flight.arrival_city AS 'To',
    flight.departure_time AS 'Departure time',
    ticket.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Passenger last name',
    customer.first_name AS 'Passenger first name'
FROM
    ticket
NATURAL JOIN
    flight
NATURAL JOIN
    airplane
NATURAL JOIN
    airline
NATURAL JOIN
    customer
ORDER BY
    ticket.ticket_id;

-- ДЗ 1 (метод 5): через LEFT JOIN - зберігає всі квитки, навіть якщо для якогось не знайдеться рейсу чи пасажира (у нашій базі таких немає, тому результат той самий),в цій базі ці зв'язки обов'язкові, тому внутрішнє і зовнішнє з'єднання тут збігаються".
SELECT
    ticket.ticket_id AS 'Ticket ID',
    airline.airline_name AS 'Airline',
    flight.flight_number AS 'Flight number',
    flight.departure_city AS 'From',
    flight.arrival_city AS 'To',
    flight.departure_time AS 'Departure time',
    ticket.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Passenger last name',
    customer.first_name AS 'Passenger first name'
FROM
    ticket
LEFT JOIN
    flight ON ticket.flight_id = flight.flight_id
LEFT JOIN
    airplane ON flight.airplane_id = airplane.airplane_id
LEFT JOIN
    airline ON airplane.airline_id = airline.airline_id
LEFT JOIN
    customer ON ticket.customer_id = customer.customer_id
ORDER BY
    ticket.ticket_id;
    
    -- ДЗ 2: Працівники авіакомпанії Fresh Air та квитки, які вони продали з 2026-09-01 по 2026-12-01 (JOIN п'яти таблиць: ticket, employee, airline, flight, customer)
SELECT
    ticket.ticket_id AS 'Ticket ID',
    employee.last_name AS 'Employee last name',
    employee.first_name AS 'Employee first name',
    airline.airline_name AS 'Airline',
    flight.flight_number AS 'Flight number',
    flight.departure_city AS 'From',
    flight.arrival_city AS 'To',
    flight.departure_time AS 'Departure time',
    ticket.transaction_moment AS 'Transaction moment',
    customer.last_name AS 'Passenger last name',
    customer.first_name AS 'Passenger first name'
FROM
    ticket
JOIN
    employee ON ticket.employee_id = employee.employee_id
JOIN
    airline ON employee.airline_id = airline.airline_id
JOIN
    flight ON ticket.flight_id = flight.flight_id
JOIN
    customer ON ticket.customer_id = customer.customer_id
WHERE
    airline.airline_name = 'Fresh Air'
    AND ticket.transaction_moment BETWEEN '2026-09-01' AND '2026-12-01'
ORDER BY
    ticket.ticket_id;
    
    -- ДЗ 3: Усі працівники та квитки, включно з працівниками без продажів і квитками без працівника (імітація FULL JOIN, бо MySQL його не підтримує: LEFT JOIN + UNION + RIGHT JOIN)
SELECT
    e.employee_id AS 'Employee ID',
    e.last_name AS 'Last Name',
    e.first_name AS 'First Name',
    e.position AS 'Position',
    t.ticket_id AS 'Ticket ID',
    t.transaction_moment AS 'Transaction Moment'
FROM
    employee AS e
LEFT JOIN
    ticket AS t ON e.employee_id = t.employee_id
UNION
SELECT
    e.employee_id AS 'Employee ID',
    e.last_name AS 'Last Name',
    e.first_name AS 'First Name',
    e.position AS 'Position',
    t.ticket_id AS 'Ticket ID',
    t.transaction_moment AS 'Transaction Moment'
FROM
    employee AS e
RIGHT JOIN
    ticket AS t ON e.employee_id = t.employee_id
ORDER BY
    `Ticket ID`;