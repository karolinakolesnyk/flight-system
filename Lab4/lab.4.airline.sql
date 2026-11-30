USE airline;

-- Завдання 4.1: Вибірка всіх зареєстрованих пасажирів (усі поля) із сортуванням за прізвищем в алфавітному порядку.
SELECT *
FROM customer
ORDER BY last_name ASC;

-- Завдання 4.2: Виведення унікальних міст розташування штаб-квартир авіакомпаній, відсортованих за алфавітом.
SELECT DISTINCT headquarters_city
FROM airline
ORDER BY headquarters_city ASC;

-- Завдання 4.3: Вибірка основної інформації про рейси (номер, міста та час вильоту/прильоту), що відправляються з Берліна, із сортуванням за номером рейсу.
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

-- Завдання 4.4: Вибірка даних пасажирів-жінок (gender = 'F'), народжених у 1990–2000 роках, із сортуванням за прізвищем в алфавітному порядку.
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

-- Завдання 4.5: Пошук літаків моделі Boeing, випущених з 2023 року, із місткістю від 300 пасажирів.
SELECT *
FROM airplane
WHERE
    model LIKE '%Boeing%'
    AND manufacture_year >= 2023
    AND capacity >= 300;

-- Завдання 4.6: Вибірка квитків класу Business або First, які мають статус оплачених ('Paid') або заброньованих ('Booked').
SELECT *
FROM ticket
WHERE
    (seat_class = 'Business' OR seat_class = 'First')
    AND (transaction_type = 'Paid' OR transaction_type = 'Booked');

-- Завдання 4.7: Вибірка всіх квитків, для яких ще не призначено конкретне місце в салоні (seat_number має значення NULL).
SELECT *
FROM ticket
WHERE
    seat_number IS NULL;
