CREATE DATABASE QuanLyLivestream;
USE QuanLyLivestream;

CREATE TABLE Creator (
    creator_id VARCHAR(10) PRIMARY KEY,
    creator_name VARCHAR(100),
    creator_email VARCHAR(100),
    creator_phone VARCHAR(20),
    creator_platform VARCHAR(50)
);

CREATE TABLE Studio (
    studio_id VARCHAR(10) PRIMARY KEY,
    studio_name VARCHAR(100),
    studio_location VARCHAR(100),
    hourly_price DECIMAL(10, 2),
    studio_status VARCHAR(50)
);

CREATE TABLE LiveSession (
    session_id INT PRIMARY KEY,
    creator_id VARCHAR(10),
    studio_id VARCHAR(10),
    session_date DATE,
    duration_hours INT,
    FOREIGN KEY (creator_id) REFERENCES Creator(creator_id),
    FOREIGN KEY (studio_id) REFERENCES Studio(studio_id)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    session_id INT,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(10, 2),
    payment_date DATE,
    FOREIGN KEY (session_id) REFERENCES LiveSession(session_id)
);

INSERT INTO Creator VALUES ('CR01', 'Nguyen Van A', 'a@live.com', '0901111111', 'Tiktok');
INSERT INTO Creator VALUES ('CR02', 'Tran Thi B', 'b@live.com', '0902222222', 'Youtube');
INSERT INTO Creator VALUES ('CR03', 'Le Minh C', 'c@live.com', '0903333333', 'Facebook');
INSERT INTO Creator VALUES ('CR04', 'Pham Thi D', 'd@live.com', '0904444444', 'Tiktok');
INSERT INTO Creator VALUES ('CR05', 'Vu Hoang E', 'e@live.com', '0905555555', 'Shopee live');

INSERT INTO Studio VALUES ('ST01', 'Studio A', 'Ha Noi', 20.00, 'Available');
INSERT INTO Studio VALUES ('ST02', 'Studio B', 'HCM', 25.00, 'Available');
INSERT INTO Studio VALUES ('ST03', 'Studio C', 'Danang', 30.00, 'Booked');
INSERT INTO Studio VALUES ('ST04', 'Studio D', 'Ha Noi', 22.00, 'Available');
INSERT INTO Studio VALUES ('ST05', 'Studio E', 'Can Tho', 18.00, 'Maintenance');

INSERT INTO LiveSession VALUES (1, 'CR01', 'ST01', '2025-05-01', 3);
INSERT INTO LiveSession VALUES (2, 'CR02', 'ST02', '2025-05-02', 4);
INSERT INTO LiveSession VALUES (3, 'CR03', 'ST03', '2025-05-03', 2);
INSERT INTO LiveSession VALUES (4, 'CR01', 'ST04', '2025-05-04', 5);
INSERT INTO LiveSession VALUES (5, 'CR05', 'ST02', '2025-05-05', 1);

INSERT INTO Payment VALUES (1, 1, 'Cash', 60.00, '2025-05-01');
INSERT INTO Payment VALUES (2, 2, 'Credit Card', 100.00, '2025-05-02');
INSERT INTO Payment VALUES (3, 3, 'Bank Transfer', 60.00, '2025-05-03');
INSERT INTO Payment VALUES (4, 4, 'Credit Card', 110.00, '2025-05-04');
INSERT INTO Payment VALUES (5, 5, 'Cash', 25.00, '2025-05-05');
SET SQL_SAFE_UPDATES = 0;
UPDATE Creator 
SET creator_platform = 'YouTube' 
WHERE creator_id = 'CR03';

UPDATE Studio 
SET studio_status = 'Available', hourly_price = hourly_price * 0.9 
WHERE studio_id = 'ST05';

DELETE FROM Payment 
WHERE payment_method = 'Cash' AND payment_date < '2025-05-03';

SELECT * FROM Studio 
WHERE studio_status = 'Available' AND hourly_price > 20;

SELECT creator_name, creator_phone FROM Creator 
WHERE creator_platform = 'Tiktok';

SELECT studio_id, studio_name, hourly_price FROM Studio 
ORDER BY hourly_price DESC;

SELECT * FROM Payment 
WHERE payment_method = 'Credit Card' 
LIMIT 3;

SELECT creator_id, creator_name FROM Creator 
LIMIT 2, 2;

SELECT 
    ls.session_id, 
    c.creator_name, 
    st.studio_name, 
    ls.duration_hours, 
    p.payment_amount
FROM LiveSession ls
INNER JOIN Creator c ON ls.creator_id = c.creator_id
INNER JOIN Studio st ON ls.studio_id = st.studio_id
INNER JOIN Payment p ON ls.session_id = p.session_id;

SELECT 
    st.studio_id, 
    st.studio_name, 
    COUNT(ls.session_id) AS so_lan_su_dung
FROM Studio st
LEFT JOIN LiveSession ls ON st.studio_id = ls.studio_id
GROUP BY st.studio_id, st.studio_name;

SELECT 
    payment_method, 
    SUM(payment_amount) AS tong_doanh_thu
FROM Payment
GROUP BY payment_method;

SELECT 
    creator_id, 
    COUNT(session_id) AS so_session
FROM LiveSession
GROUP BY creator_id
HAVING COUNT(session_id) >= 2;

SELECT * FROM Studio 
WHERE hourly_price > (SELECT AVG(hourly_price) FROM Studio);

SELECT DISTINCT c.creator_name, c.creator_email
FROM Creator c
INNER JOIN LiveSession ls ON c.creator_id = ls.creator_id
INNER JOIN Studio st ON ls.studio_id = st.studio_id
WHERE st.studio_name = 'Studio B';

SELECT 
    ls.session_id, 
    c.creator_name, 
    st.studio_name, 
    p.payment_method, 
    p.payment_amount
FROM LiveSession ls
INNER JOIN Creator c ON ls.creator_id = c.creator_id
INNER JOIN Studio st ON ls.studio_id = st.studio_id
INNER JOIN Payment p ON ls.session_id = p.session_id;