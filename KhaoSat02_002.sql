
CREATE DATABASE cinema_db;
USE cinema_db;

CREATE TABLE Movies (
	movie_id VARCHAR(5) Primary key , 
    title VARCHAR(100) UNIQUE not null,
    genre VARCHAR(50) not null,
    duration INT not null CHECK(duration>0),
    ticket_price DECIMAL(10,2) not null ,
    status VARCHAR(20) DEFAULT 'Coming Soon'
);

CREATE TABLE Customers (
	customer_id VARCHAR(5) Primary key ,
    full_name VARCHAR(100) not null,
    email VARCHAR(100) not null UNIQUE,
    phone VARCHAR (15) not null,
    customer_type VARCHAR(50) not null
);

CREATE TABLE Bookings (
	booking_id INT Primary key auto_increment,
    movie_id VARCHAR(5) not null,
    customer_id VARCHAR (5) not null,
    booking_date DATE not null,
    seat_number VARCHAR(10) ,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Payments (
	payment_id INT Primary key auto_increment,
    booking_id INT not null,
    amount DECIMAL(10,2) not null ,
    payment_method VARCHAR(50) not null,
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id)
);
ALTER TABLE Movies
add release_year INT;

INSERT INTO Movies VALUES 
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000, 'Showing', 2024); 
--  
INSERT INTO Customers  VALUES
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

INSERT INTO Bookings VALUES
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08');

INSERT INTO Payments VALUES
(1, 1, 100000, 'Ví điện tử'),
(2, 2, 90000, 'Tiền mặt'),
(3, 3, 150000, 'Thẻ') ;

-- SỬa , xoá

UPDATE Customers
SET customer_type = 'VIP'
WHERE customer_id = 'C02';

UPDATE Movies
SET ticket_price = ticket_price * 0.95
WHERE genre = 'Tâm lý';

DELETE FROM Payments 
WHERE amount < 100000;

UPDATE Movies
SET status = 'Ended'
WHERE release_year < 2024;

UPDATE Bookings
SET seat_number = 'S00'
WHERE booking_date >= '2025-11-01' AND booking_date <= '2025-11-30' AND  seat_number IS NULL AND customer_id ='C01';

-- Truy xuất
-- Cơ bản
-- 1 
SELECT * FROM Movies
WHERE ticket_price >= 80000 AND ticket_price <= 120000;

-- 2 
SELECT full_name,email FROM Customers
WHERE full_name LIKE ('Nguyễn%');

-- 3 
SELECT title,genre,duration FROM Movies
ORDER BY duration DESC;

-- 4 
SELECT * FROM Movies
ORDER BY release_year DESC
LIMIT 3;

-- 5 
SELECT * FROM Bookings
WHERE booking_date >= '2025-11-01' AND booking_date <= '2025-11-30';

-- 6 
SELECT * FROM Movies
WHERE title LIKE ('L%i');

-- 7
SELECT * FROM Bookings
WHERE booking_date >= '2025-11-01' AND booking_date <= '2025-12-15';

-- 8 Sắp xếp danh sách khách hàng theo tên (A-Z). 
SELECT * FROM Customers
ORDER BY full_name ASC;

-- Nâng cao 
-- 1 Hiển thị thông tin đặt vé của khách hàng loại 'VIP'.
SELECT * FROM Bookings b
JOIN Customers c ON c.customer_id = b.customer_id
WHERE c.customer_type = 'VIP';

-- 2 Thống kê mỗi thể loại có bao nhiêu bộ phim
SELECT genre, COUNT(genre) as 'Số lượng'
FROM Movies
GROUP BY genre;

-- 4 Tìm các bộ phim chưa từng được đặt vé.
SELECT * 
FROM Movies 
WHERE movie_id NOT IN (
	SELECT movie_id
    FROM Bookings
);
-- 8
SELECT title FROM Movies	
WHERE genre = 'Hành động' and exists(
	SELECT movie_id 
	FROM Bookings
);



