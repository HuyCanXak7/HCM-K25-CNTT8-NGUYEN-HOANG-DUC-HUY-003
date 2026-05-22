CREATE DATABASE booking_hotel_DB;
USE booking_hotel_DB;

CREATE TABLE Guest( 
guest_id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(255) NOT NULL, 
 email VARCHAR(255) NOT NULL,
 phone INT NOT NULL UNIQUE, 
 loyatly_points INT DEFAULT 0 
 );
 
CREATE TABLE Guest_Profiles( 
profile_id INT PRIMARY KEY,
guest_id INT, 
FOREIGN KEY (guest_id) REFERENCES Guest(guest_id), 
address VARCHAR(255) NOT NULL, 
birthday DATE NOT NULL, 
national_id INT NOT NULL UNIQUE 
);

CREATE TABLE Rooms( 
room_id INT PRIMARY KEY, 
room_name VARCHAR(255) NOT NULL, 
room_type VARCHAR(255), 
price_per_night DECIMAL(10,2), 
room_status VARCHAR(255) 
);

CREATE TABLE Bookings( 
booking_id INT PRIMARY KEY, 
guest_id INT, FOREIGN KEY (guest_id) REFERENCES Guest(guest_id), 
check_in_date DATE NOT NULL, 
check_out_date DATE NOT NULL, 
total_charge DECIMAL (10,2) NOT NULL, 
booking_status VARCHAR(255), 
room_id INT, 
FOREIGN KEY (room_id) REFERENCES Rooms(room_id) 
);

CREATE TABLE Room_log( log_in INT PRIMARY KEY, 
room_id INT, 
FOREIGN KEY (room_id) REFERENCES Rooms(room_id), 
action_type VARCHAR(255), 
change_note VARCHAR(255) NOT NULL, 
logged_at DATE  
);

INSERT INTO Guest 
VALUES	(1,'Nguyen Van A','anv@gmail.com',901234567,150),   
		(2,'Tran Thi B','btt@gmail.com',912345678,500),         
		(3,'Le Van C','cle@gmail.com',922334455,0),         
		(4,'Pham Minh D','dpham@gmail.com',933445566,1000),         
		(5,'Hoang Anh E','ehoang@gmail.com',944556677,20);

INSERT INTO Guest_profiles 
VALUES	(101,1,'123 Le Loi, Q1, HCM',1990-05-15,12345),   
		(102,2,'456 Nguyen Hue, Q1, HCM',1985-10-20,23456),         
        (103,3,'789 Phan Chu Trinh, Da Nang',1995-12-1,34567),         
        (104,4,'101 Hoang Hoa Tham, Ha Noi',1988-03-25,45678),         
        (105,5,'202 Tran Hung Dao, Can Tho',2000-07-10,56789);
	
INSERT INTO Rooms 
VALUES	(1,'Room 101','Standard',100000,'Available'),   
		(2,'Room 202','Deluxe',5000000,'Occupied'),         
        (3,'Room 303','Suite',300000,'Available'),         
        (4,'Room 404','Standard',200000,'Occupied'),         
        (5,'Room 205','Deluxe',2000000,'Maintenance');

INSERT INTO bookings
VALUES(1001,1,'2023-11-15','2023-11-18',300000,'Completed',1);
INSERT INTO bookings
VALUES(1002,2,'2023-12-01','2023-12-04',20000000,'Completed',2);
INSERT INTO bookings
VALUES(1003,1,'2021-01-10','2013-01-11',5000000,'Pending',2);
INSERT INTO bookings
VALUES('1004','3','2023-05-20','2025-05-22','900000','Cancelled','3');
INSERT INTO bookings
VALUES(1005,4,'2024-01-18','2024-01-20',8000000,'Completed',4);

INSERT INTO `booking_hotel_db`.`room_log` (`log_in`, `room_id`, `action_type`, `change_note`, `logged_at`) 
VALUES ('2', '1', 'Check-out', 'Guest checked out', '2023-11-15');
INSERT INTO `booking_hotel_db`.`room_log` (`log_in`, `room_id`, `action_type`, `change_note`, `logged_at`) 
VALUES ('3', '4', 'Maintenance', 'Room reported as damaged', '2323-11-20');
INSERT INTO `booking_hotel_db`.`room_log` (`log_in`, `room_id`, `action_type`, `change_note`, `logged_at`) 
VALUES ('4', '2', 'Check-in', 'New guest arrival', '2023-11-20');
INSERT INTO `booking_hotel_db`.`room_log` (`log_in`, `room_id`, `action_type`, `change_note`, `logged_at`) 
VALUES ('5', '3', 'Maintenance', 'Schedule', '2023-12-01');

SET SQL_SAFE_UPDATES = 0;

UPDATE guest
SET loyatly_points = loyatly_points + 200
WHERE email LIKE '%@gmail.com';

SELECT room_name,price_per_night,room_status
FROM rooms
WHERE price_per_night > 1000000 OR room_status ='Maintenance' OR room_type='Suite';

SELECT full_name,email
FROM guest 
WHERE email LIKE '%@gmail.com' AND loyatly_points BETWEEN 50 AND 300;

SELECT booking_id
FROM bookings
ORDER BY total_charge ASC 
LIMIT 2 OFFSET 2;

SELECT full_name,national_id,booking_id,check_in_date,total_charge
FROM guest,guest_profiles,bookings;

CREATE INDEX idx_booking_status_cgh
ON bookings(booking_status,check_in_date);

DELIMITER //
CREATE TRIGGER trg_update_loyatly_points
AFTER UPDATE 
FOR EACH ROW 
BEGIN 

END //
DELIMITER ;