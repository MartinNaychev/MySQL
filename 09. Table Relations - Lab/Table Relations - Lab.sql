-- 01 Mountains and Peaks
CREATE TABLE mountains (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);

CREATE TABLE peaks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    mountain_id INT,
    CONSTRAINT fk_peaks_mountains FOREIGN KEY (mountain_id)
        REFERENCES mountains (id)
);








-- 02 Trip Organization
SELECT 
    driver_id,
    vehicle_type,
    CONCAT(c.first_name, ' ', c.last_name) AS driver_name
FROM
    vehicles v
        JOIN
    campers c ON c.id = v.driver_id;







-- 03 SoftUni Hiking
SELECT 
    starting_point,
    end_point,
    leader_id,
    CONCAT(c.first_name, ' ', c.last_name) AS leader_name
FROM
    routes r
        JOIN
    campers c ON c.id = r.leader_id;
    
    
    
    
-- 04  Delete Mountains

CREATE TABLE mountains (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);



CREATE TABLE peaks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    mountain_id INT,
    CONSTRAINT fk_peaks_mountains FOREIGN KEY (mountain_id)
        REFERENCES mountains (id)
        ON DELETE CASCADE
); 
    
    
    
    
    

-- 04 TEST

INSERT INTO mountains(name) VALUES
('Vitosa'),
('Rila');

INSERT INTO peaks(name, mountain_id) VALUES
('Cherni Vrah', 1),
('Musala', 2),
('Malyovica',2);

DELETE FROM mountains 
WHERE
    id = 2;


