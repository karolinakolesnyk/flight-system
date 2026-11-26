USE airline;

-- Завдання 4.1
SELECT *
FROM customer
ORDER BY last_name ASC;

-- Завдання 4.2 
SELECT DISTINCT headquarters_city
FROM airline
ORDER BY headquarters_city ASC;

-- Завдання 4.3
SELECT
    flight_number,
    departure_city,
    arrival_city,
    departure_time,
    arrival_time
FROM
    flight
WHERE
    departure_city = 'Berlin'
ORDER BY
    flight_number ASC;

-- Завдання 4.4
SELECT
    first_name,
    last_name,
    gender,
    birth_date,
    phone_number
FROM
    customer
WHERE
    gender = 'F'
    AND birth_date BETWEEN '1990-01-01' AND '2000-12-31'
ORDER BY
    last_name ASC;

-- Завдання 4.5
SELECT *
FROM airplane
WHERE
    model LIKE '%Boeing%'
    AND manufacture_year >= 2023
    AND capacity >= 300;

-- Завдання 4.6
SELECT *
FROM ticket
WHERE
    (seat_class = 'Business' OR seat_class = 'First')
    AND (transaction_type = 'Paid' OR transaction_type = 'Booked');

-- Завдання 4.7
SELECT *
FROM ticket
WHERE
    seat_number IS NULL;
