-- 01


SELECT 
    e.employee_id, e.job_title, e.address_id, a.address_text
FROM
    employees e
        JOIN
    addresses a ON e.address_id = a.address_id
ORDER BY e.address_id
LIMIT 5;




-- 02

SELECT 
    e.first_name, e.last_name, t.name, a.address_text
FROM
    employees e
        JOIN
    addresses a ON e.address_id = a.address_id
        JOIN
    towns t ON a.town_id = t.town_id
ORDER BY e.first_name , e.last_name
LIMIT 5;






-- 03

SELECT 
    e.employee_id, e.first_name, e.last_name, d.name
FROM
    employees e
        JOIN
    departments d ON e.department_id = d.department_id
WHERE
    d.name = 'Sales'
ORDER BY e.employee_id DESC;
 






-- 04


SELECT 
    e.employee_id, e.first_name, e.salary, d.name
FROM
    employees e
        JOIN
    departments d ON e.department_id = d.department_id
WHERE
    e.salary > 15000
ORDER BY e.department_id DESC
LIMIT 5;






-- 05

SELECT 
    e.employee_id, e.first_name
FROM
    employees e
        LEFT JOIN
    employees_projects ep ON e.employee_id = ep.employee_id
WHERE
    ep.project_id IS NULL
ORDER BY e.employee_id DESC
LIMIT 3;




-- 06

SELECT 
    e.first_name, e.last_name, e.hire_date, d.name
FROM
    employees e
        JOIN
    departments d ON e.department_id = d.department_id
WHERE
    d.name IN ('Sales' , 'Finance')
        AND e.hire_date > '1991-01-01'
ORDER BY e.hire_date;





-- 07 


SELECT 
    e.employee_id, e.first_name, p.name
FROM
    employees e
        JOIN
    employees_projects ep ON e.employee_id = ep.employee_id
        JOIN
    projects p ON ep.project_id = p.project_id
WHERE
    p.end_date IS NULL
        AND p.start_date >= '2002-08-14'
ORDER BY e.first_name , p.name
LIMIT 5;





-- 08

SELECT 
    e.employee_id,
    e.first_name,
    IF(YEAR(p.start_date) >= 2005,
        NULL,
        p.name) AS project_name
FROM
    employees e
        JOIN
    employees_projects ep ON e.employee_id = ep.employee_id
        JOIN
    projects p ON ep.project_id = p.project_id
WHERE
    e.employee_id = 24
ORDER BY project_name;




-- 09

SELECT
e.employee_id, e.first_name,e.manager_id,m.first_name
FROM
employees e
JOIN employees m
ON e.manager_id = m.employee_id
WHERE e.manager_id IN (3,7)
ORDER BY e.first_name;







-- 10

SELECT
e.employee_id, CONCAT_WS(' ', e.first_name,e.last_name) AS employee_name, CONCAT_WS(' ', m.first_name, m.last_name) AS manager_name, d.name
FROM
employees e
JOIN employees m
ON e.manager_id = m.employee_id
JOIN departments d
ON e.department_id = d.department_id
ORDER BY e.employee_id 
LIMIT 5;
 
 
 
 
 
 -- 11
 
SELECT
AVG(salary) AS min_average_salary
FROM
employees
GROUP BY department_id
ORDER BY min_average_salary
LIMIT 1;




-- 12


SELECT 
    mc.country_code, m.mountain_range, p.peak_name, p.elevation
FROM
    mountains_countries mc
        JOIN
    mountains m ON mc.mountain_id = m.id
        JOIN
    peaks p ON m.id = p.mountain_id
WHERE
    mc.country_code = 'BG'
        AND p.elevation > 2835
ORDER BY p.elevation DESC;








-- 13

SELECT 
    country_code, COUNT(*) AS mountain_range
FROM
    mountains_countries
GROUP BY country_code
HAVING country_code IN ('BG' , 'US', 'RU')
ORDER BY mountain_range DESC;




-- 14

SELECT
c.country_name, r.river_name
FROM
countries c
LEFT JOIN countries_rivers cr
ON c.country_code = cr.country_code
LEFT JOIN rivers r
ON r.id = cr.river_id
WHERE c.continent_code = 'AF'
ORDER BY c.country_name
LIMIT 5;




-- 15

SELECT 
    c.continent_code,
    c.currency_code,
    COUNT(*) AS currency_usage
FROM
    countries c
GROUP BY c.continent_code , c.currency_code
HAVING currency_usage > 1
    AND currency_usage = (SELECT 
        COUNT(*) AS currency_usage
    FROM
        countries
    WHERE
        continent_code = c.continent_code
    GROUP BY currency_code
    ORDER BY currency_usage DESC
    LIMIT 1)
ORDER BY c.continent_code , c.currency_code;








-- 16

SELECT
COUNT(*) AS country_count
FROM
mountains_countries mc
RIGHT JOIN countries c
ON mc.country_code = c.country_code
WHERE mountain_id IS NULL;









-- 17


SELECT
c.country_name,MAX(p.elevation) AS highest_peak_elevation, MAX(r.length) AS longest_river_length
FROM
countries c
JOIN mountains_countries mc
ON mc.country_code = c.country_code
JOIN mountains m
ON m.id = mc.mountain_id
JOIN peaks p
ON p.mountain_id = m.id
JOIN countries_rivers cr
ON c.country_code = cr.country_code
JOIN rivers r
ON cr.river_id = r.id
GROUP BY c.country_name
ORDER BY highest_peak_elevation DESC, longest_river_length DESC, c.country_name
LIMIT 5
