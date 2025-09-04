-- 01

DELIMITER $$

CREATE PROCEDURE usp_get_employees_salary_above_35000 ()
BEGIN
	SELECT
	first_name, last_name
	FROM
	employees
	WHERE salary > 35000
	ORDER BY first_name, last_name, employee_id;


END $$

DELIMITER ;

CALL usp_get_employees_salary_above_35000 ();





-- 02


DELIMITER $$
CREATE PROCEDURE usp_get_employees_salary_above (target_salary DECIMAL (12,4))
BEGIN
	SELECT
	first_name, last_name
	FROM
	employees
	WHERE salary >= target_salary
	ORDER BY first_name, last_name, employee_id;

END $$


DELIMITER ;


CALL usp_get_employees_salary_above(45000);





-- 03


DELIMITER $$

CREATE PROCEDURE usp_get_towns_starting_with (parameter VARCHAR (20))
BEGIN

	SELECT
	name
	FROM
	towns
	WHERE name LIKE CONCAT(parameter, '%')
	ORDER BY name;

END $$

DELIMITER ;

CALL usp_get_towns_starting_with('b');





-- 04




DELIMITER $$
CREATE PROCEDURE usp_get_employees_from_town (town_name VARCHAR(20))
BEGIN

	SELECT
	e.first_name , e.last_name
	FROM
	towns t
	JOIN addresses a
	ON t.town_id = a.town_id
	JOIN employees e
	ON a.address_id = e.address_id
	WHERE t.name = town_name
	ORDER BY e.first_name, e.last_name , e.employee_id;

END $$

DELIMITER ;

CALL usp_get_employees_from_town('Sofia');







-- 05
DELIMITER $$
CREATE FUNCTION ufn_get_salary_level(salary DECIMAL(13,2))
RETURNS VARCHAR(7)
NO SQL
BEGIN
	DECLARE salary_level VARCHAR(7);
	IF (salary<30000)
		THEN SET salary_level = 'Low';
	ELSEIF (salary BETWEEN 30000 AND 50000)
		THEN SET salary_level = 'Average';
	ELSE
		SET salary_level = 'High';
	END IF;
	RETURN salary_level;

END $$

DELIMITER ;


SELECT ufn_get_salary_level(13500.00);
SELECT ufn_get_salary_level (30000);
SELECT ufn_get_salary_level (125500);






-- 06


DELIMITER $$
CREATE FUNCTION ufn_get_salary_level(salary DECIMAL(13,2))
RETURNS VARCHAR(7)
NO SQL
BEGIN
	DECLARE salary_level VARCHAR(7);
	IF (salary<30000)
		THEN SET salary_level = 'Low';
	ELSEIF (salary BETWEEN 30000 AND 50000)
		THEN SET salary_level = 'Average';
	ELSE
		SET salary_level = 'High';
	END IF;
	RETURN salary_level;

END $$

CREATE PROCEDURE usp_get_employees_by_salary_level (salary_level VARCHAR(7))
BEGIN
SELECT
e.first_name, e.last_name
FROM
employees e
WHERE salary_level = ufn_get_salary_level(e.salary)
ORDER BY first_name DESC, last_name DESC;
END $$

DELIMITER ;
CALL usp_get_employees_by_salary_level('High');








-- 07

DELIMITER $$
CREATE FUNCTION ufn_is_word_comprised(set_of_letters varchar(50), word varchar(50))
RETURNS TINYINT
NO SQL
BEGIN

DECLARE output TINYINT;
SET output = (SELECT word REGEXP CONCAT('^[' , set_of_letters,']+$'));
RETURN output; 

END $$
DELIMITER ;


SELECT ufn_is_word_comprised('oistmiahf', 'Sofia');




-- 08


DELIMITER $$
CREATE PROCEDURE usp_get_holders_full_name()
BEGIN
SELECT
CONCAT_WS(' ', first_name, last_name) AS full_name
FROM
account_holders
ORDER BY full_name, id;

END $$

DELIMITER ;


CALL  usp_get_holders_full_name;






-- 09


DELIMITER $$
CREATE PROCEDURE usp_get_holders_with_balance_higher_than(number DECIMAL(18,2))
BEGIN

SELECT
first_name, last_name
FROM
account_holders ah
JOIN accounts a ON a.account_holder_id = ah.id
GROUP BY a.account_holder_id
HAVING SUM(balance) > number
ORDER BY a.account_holder_id;

END $$
DELIMITER ;



CALL usp_get_holders_with_balance_higher_than(7000);





-- 10

DELIMITER $$
CREATE FUNCTION ufn_calculate_future_value ( initial_sum DECIMAL (12,4), interest_rate DECIMAL (12,4), years INT )
RETURNS DECIMAL (12,4)
NO SQL
BEGIN

RETURN (SELECT initial_sum * POW((1+ interest_rate), years));
END $$

DELIMITER ;

SELECT UFN_CALCULATE_FUTURE_VALUE(1000, 0.5, 5);







-- 11



DELIMITER $$
CREATE PROCEDURE usp_calculate_future_value_for_account (account_id INT, interest_rate DECIMAL(12,4))
BEGIN


SELECT
a.id AS 'account_id', ah.first_name, ah.last_name, a.balance AS current_balance , ufn_calculate_future_value(balance, interest_rate, 5) AS 'balance_in_5_years'
FROM
accounts a
JOIN account_holders ah ON a.account_holder_id = ah.id
WHERE a.id = account_id;


END $$
DELIMITER ;

CALL  usp_calculate_future_value_for_account(5, 0.1);





-- 12


DELIMITER $$
CREATE PROCEDURE usp_deposit_money(account_id INT, money_amount DECIMAL (12,4))
BEGIN
START TRANSACTION;

UPDATE accounts 
SET 
    balance = balance + money_amount
WHERE
    id = account_id;

IF (money_amount>0) THEN 
	COMMIT;
ELSE 
	ROLLBACK;
END IF;

END $$
DELIMITER ;


CALL usp_deposit_money(1,10);
SELECT 
    *
FROM
    accounts
WHERE
    id = 1;
    
    
    
    
    
    
    
-- 13


DELIMITER $$

CREATE PROCEDURE usp_withdraw_money(acc_id INT, money_amount DECIMAL(12,4))
BEGIN
START TRANSACTION;

UPDATE accounts
SET 
    balance = balance - money_amount
WHERE
    id = acc_id;

IF (money_amount <= 0) 
	THEN ROLLBACK;
ELSEIF ((SELECT balance FROM accounts WHERE id=acc_id)<money_amount) 
        
	THEN ROLLBACK;
ELSE 
	COMMIT;
END IF;


END $$
DELIMITER ;

CALL usp_withdraw_money(1,10);
SELECT 
    *
FROM
    accounts
WHERE
    id = 1;
    
    
    
    
    
    -- 14
    
    
 DELIMITER $$

CREATE PROCEDURE usp_transfer_money(from_acc_id INT, to_acc INT,money_amount DECIMAL(12,4))
BEGIN

START TRANSACTION;

IF ((SELECT COUNT(*) FROM accounts WHERE id = from_acc_id) = 0 OR (SELECT COUNT(*) FROM accounts WHERE id = to_acc) = 0 OR money_amount < 0 OR from_acc_id = to_acc 
OR (SELECT balance FROM accounts WHERE id = from_acc_id) < money_amount) THEN ROLLBACK;
ELSE 
UPDATE accounts
SET balance = balance + money_amount
WHERE id = to_acc;
UPDATE accounts 
SET 
    balance = balance - money_amount
WHERE
    id = from_acc_id;
COMMIT;
END IF;

END $$
DELIMITER ;


CALL usp_transfer_money(1,2,10);
SELECT 
    *
FROM
    accounts
WHERE
    id = 1;
    
    
    
    
    
    
    
-- 15


CREATE TABLE logs (
log_id INT PRIMARY KEY AUTO_INCREMENT  ,
account_id INT,
old_sum DECIMAL(12,4),
new_sum DECIMAL(12,4)
);


DELIMITER $$
CREATE TRIGGER tr_accounts_update
AFTER UPDATE 
ON accounts
FOR EACH ROW
BEGIN
INSERT INTO logs (account_id, old_sum, new_sum) VALUES
(NEW.id, OLD.balance, NEW.balance);

END$$
DELIMITER ;

CALL usp_deposit_money(1,10);

UPDATE accounts
SET balance = balance + 10
WHERE account_holder_id = 1;






-- 16


CREATE TABLE notification_emails(
id INT PRIMARY KEY AUTO_INCREMENT,
recipient INT,
subject VARCHAR(255),
body TEXT
);

DELIMITER $$
CREATE TRIGGER tr_logs_insert
AFTER INSERT
ON logs
FOR EACH ROW
BEGIN
INSERT INTO notification_emails(recipient, subject, body) VALUES
(new.account_id,
CONCAT('Balance change for account: ', new.account_id),
CONCAT('On ', DATE_FORMAT(NOW(), '%b %d %Y'), ' at ',
DATE_FORMAT(NOW(), '%r'),'your balance was changed from ',
ROUND(new.old_sum, 0),' to ', ROUND(new.new_sum, 0), '.') 
  );
END $$

DELIMITER ;

