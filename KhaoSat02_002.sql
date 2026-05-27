CREATE DATABASE KhaoSat02;
USE KhaoSat02;

CREATE TABLE Movies (
    movie_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    genre VARCHAR(50) NOT NULL,
    duration INT NOT NULL CHECK (duration > 0),
    ticket_price DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Coming Soon',
    release_year INT
);

CREATE TABLE Customers (
    customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    customer_type VARCHAR(50) NOT NULL
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id VARCHAR(5) NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
    booking_date DATE NOT NULL,
    seat_number VARCHAR(10),
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);

INSERT INTO Movies VALUES 
	('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
	('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
	('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
	('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
	('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);
    
INSERT INTO Customers  VALUES 
	('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
	('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
	('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
	('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
	('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP') ;

INSERT INTO Bookings  VALUES 
	(1, 'V01', 'C01', '2025-11-10', 'A12'),
	(2, 'V03', 'C03', '2025-11-12', 'B05'),
	(3, 'V05', 'C05', '2025-11-15', 'F01'),
	(4, 'V01', 'C02', '2025-12-01', 'A13'),
	(5, 'V03', 'C01', '2025-12-05', 'C10'),
	(6, 'V05', 'C04', '2025-12-10', 'G08') ;
    
INSERT INTO Payments  VALUES 
	(1, 1, 100000.00, 'Ví điện tử'),
	(2, 2, 90000.00, 'Tiền mặt'),
	(3, 3, 150000.00, 'Thẻ') ;
    
UPDATE Customers
SET customer_type = 'VIP'
WHERE customer_id = 'C02';

SET SQL_SAFE_UPDATES = 0;
UPDATE Movies
SET ticket_price = ticket_price * 0.05
WHERE genre = 'Tâm lý';

-- Xóa payment < 100000
DELETE FROM Payments
WHERE amount < 100000;

-- Update phim trước 2024
UPDATE Movies
SET status = 'Ended'
WHERE release_year < 2024;

-- Update seat_number nếu NULL
UPDATE Bookings
SET seat_number = 'S00'
WHERE customer_id = 'C01'
  AND booking_date BETWEEN '2025-11-01' AND '2025-11-30'
  AND seat_number IS NULL;

-- cơ bản //
-- 1
SELECT * FROM Movies
WHERE ticket_price BETWEEN 80000 AND 120000;

-- 2
SELECT full_name, email
FROM Customers
WHERE full_name LIKE 'Nguyễn%';

-- 3
SELECT title, genre
FROM Movies
ORDER BY duration DESC;

-- 4
SELECT *
FROM Movies
ORDER BY release_year DESC
LIMIT 3;

-- 5
SELECT *
FROM Bookings
WHERE MONTH(booking_date) = 11 AND YEAR(booking_date) = 2025;

-- 6
SELECT *
FROM Movies
WHERE title LIKE 'L%' OR title LIKE '%i';

-- 7
SELECT *
FROM Bookings
WHERE booking_date BETWEEN '2025-11-01' AND '2025-12-15';

-- 8
SELECT *
FROM Customers
ORDER BY full_name ASC;

-- Nâng cao //

-- 1
SELECT b.*, c.full_name
FROM Bookings b
JOIN Customers c ON b.customer_id = c.customer_id
WHERE c.customer_type = 'VIP';

-- 2
SELECT genre, COUNT(*) AS total_movies
FROM Movies
GROUP BY genre;

-- 3
SELECT c.customer_id, c.full_name, COUNT(b.booking_id) AS total_bookings
FROM Customers c
LEFT JOIN Bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.full_name;

-- 4
SELECT m.*
FROM Movies m
LEFT JOIN Bookings b ON m.movie_id = b.movie_id
WHERE b.booking_id IS NULL;

-- 5
SELECT c.full_name, SUM(p.amount) AS total_paid
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
JOIN Payments p ON b.booking_id = p.booking_id
GROUP BY c.full_name;

-- 6
SELECT c.full_name
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id
HAVING COUNT(DISTINCT b.movie_id) > 2;

-- 7
SELECT DISTINCT c.full_name
FROM Customers c
JOIN Bookings b ON c.customer_id = b.customer_id
JOIN Movies m ON b.movie_id = m.movie_id
WHERE m.ticket_price = (SELECT MAX(ticket_price) FROM Movies);

-- 8
SELECT DISTINCT m.*
FROM Movies m
JOIN Bookings b ON m.movie_id = b.movie_id
WHERE m.genre = 'Hành động';

