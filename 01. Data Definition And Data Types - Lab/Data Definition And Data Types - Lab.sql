-- 01 Create Tables


CREATE TABLE `employees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `categories` (


id INT AUTO_INCREMENT PRIMARY KEY,
`name` VARCHAR(50) NOT NULL
);
CREATE TABLE `products`(
`id` INT PRIMARY KEY AUTO_INCREMENT,
`name` VARCHAR(50) NOT NULL,
`category_id` INT NOT NULL
);



-- 02  Insert Data in Tables

INSERT INTO `employees` VALUES 
(5, 'SQL', 'Inserted'),
(6, 'Double', 'Quotes'),
(7, 'Ruin', 'AI');



-- 03  Alter Tables

ALTER TABLE employees
ADD COLUMN middle_name VARCHAR(50);



-- 04  Modifying Columns

ALTER TABLE employees
MODIFY COLUMN middle_name VARCHAR(100);
