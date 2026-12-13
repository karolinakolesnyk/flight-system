-- ДЗ 1: Каталог літаків Beyond Air (ідентифікатор, назва, характеристики)
-- Airplane ID: номер літака з нулями до 4 символів; Airplane Name: [авіакомпанія] :: [модель];
-- Info: [виробник] - [кількість місць] SEATS - [рік випуску] у верхньому регістрі; сортування за авіакомпанією.
SELECT LPAD(p.airplane_id, 4, '0') AS 'Airplane ID',
 CONCAT(a.airline_name, ' :: ', p.model) AS 'Airplane Name',
 UPPER(CONCAT_WS(' - ', SUBSTRING_INDEX(p.model, ' ', 1), CONCAT(p.capacity, ' seats'), p.manufacture_year)) AS 'Info'
FROM airplane AS p JOIN airline AS a ON p.airline_id = a.airline_id
ORDER BY a.airline_name;

-- ДЗ 2: Виручка від продажу квитків Beyond Air помісячно (місяць, загальна виручка, квартал і рік)
-- Примітка: враховано лише оплачені квитки (Paid); броні (Booked), скасовані (Cancelled) та повернені (Refunded) квитки не є виручкою.
SELECT LPAD(MONTH(t.transaction_moment), 2, '0') AS 'Month',
 FORMAT(SUM(t.price), 2) AS 'Total revenue',
 CONCAT('Quarter ', QUARTER(t.transaction_moment), ' - ', YEAR(t.transaction_moment)) AS 'Sales Period'
FROM ticket AS t
WHERE t.transaction_type = 'Paid'
GROUP BY `Sales Period`, `Month`
ORDER BY MIN(t.transaction_moment);

-- ДЗ 3 (1): Рейси, загальна виручка від квитків на які перевищує 10 000
-- Примітка: враховано лише оплачені квитки (Paid); сортування за спаданням суми.
SELECT f.flight_id AS 'Flight ID', f.flight_number AS 'Flight number',
 CONCAT(f.departure_city, ' - ', f.arrival_city) AS 'Route',
 DATE_FORMAT(f.departure_time, '%d %M %Y') AS 'Departure date',
 COUNT(t.ticket_id) AS 'Tickets sold', ROUND(SUM(t.price), 2) AS 'Total Amount'
FROM ticket AS t JOIN flight AS f ON t.flight_id = f.flight_id
WHERE t.transaction_type = 'Paid'
GROUP BY f.flight_id HAVING SUM(t.price) > 10000
ORDER BY SUM(t.price) DESC;

-- ДЗ 3 (2): ТОП-10 пасажирів за загальною сумою оплачених квитків
-- Логіка запиту: сума цін усіх оплачених квитків пасажира, сортування за спаданням, LIMIT 10.
SELECT LPAD(c.customer_id, 3, '0') AS 'Customer ID', c.last_name AS 'Customer last name',
 c.first_name AS 'Customer first name', COUNT(t.ticket_id) AS 'Tickets',
 ROUND(SUM(t.price), 2) AS 'Total Amount'
FROM ticket AS t JOIN customer AS c ON t.customer_id = c.customer_id
WHERE t.transaction_type = 'Paid'
GROUP BY c.customer_id ORDER BY SUM(t.price) DESC LIMIT 10;