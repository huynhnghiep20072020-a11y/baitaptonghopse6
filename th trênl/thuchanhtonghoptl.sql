CREATE DATABASE telephone_directory_db;
USE telephone_directory_db;

CREATE TABLE contact_details (
	id INT PRIMARY KEY AUTO_INCREMENT,
    time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    duration INT NOT NULL,
    contact_id INT NOT NULL,
    FOREIGN KEY (contact_id) REFERENCES contacts(id) ON DELETE CASCADE
);

CREATE TABLE blacklist_contacts (
	id INT PRIMARY KEY AUTO_INCREMENT,
    contact_id INT NOT NULL,
    blocked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO contact_details (duration, contact_id) 
VALUES
	(30, 2),
    (90, 5),
    (3600, 10),
    (1, 25),
    (45, 8);

INSERT INTO blacklist_contacts (contact_id) VALUES 
(20),
(40),
(32);

SELECT * FROM contact_details;

SELECT * FROM blacklist_contacts;

-- Lấy ra thông tin chi tiết cuộc gọi
SELECT c.id, c.name, c.phone_number, cd.duration FROM contacts c 
JOIN contact_details cd
ON c.id = cd.contact_id;

-- Lấy ra thông tin chi tiết bị block
SELECT c.id, c.phone_number, c.name FROM contacts c
JOIN blacklist_contacts bc
ON c.id = bc.contact_id;

-- Về nhà: Tìm hiểu phương pháp cốt lõi để JOIN, phân biệt với liên kết khoá ngoại
SELECT COUNT(id) AS total_contact FROM contacts;
SELECT MAX(contact_count) max_call FROM contacts;
SELECT MIN(contact_count) min_call FROM contacts;
AVG(contact_count) avg_call;
-- go nhóm tahnfh phố 
SELECT city, COUNT(id) city_count FROM contact GROUP BY city HAVING COUNT(id) <10;
SELECT *FROM contact HAVING contact_count >5;

