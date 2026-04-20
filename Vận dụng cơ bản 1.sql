DROP DATABASE IF EXISTS Shop;
CREATE DATABASE Shop;
USE Shop;

CREATE TABLE restaurant (
    id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_name VARCHAR(200) NOT NULL,
    address VARCHAR(200) NOT NULL,
    rating DECIMAL(2,1) NOT NULL,
    district ENUM('Quận 1', 'Quận 2', 'Quận 3') NOT NULL
);

INSERT INTO restaurant (restaurant_name, address, rating, district) 
VALUES

('Bánh cuốn Thanh Vân', '22 Võ Văn Tần', 4.1, 'Quận 3'),
('Phở Thìn Lò Đúc', '10 Thảo Điền', 4.8, 'Quận 2'),
('Phở Thìn Bờ Hồ', '36 Thanh Hóa', '3.6', 'Quận 1');

SELECT restaurant_name, address, rating
FROM restaurant
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0
ORDER BY rating DESC;

SELECT * FROM restaurant;

SELECT restaurant_name, address, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;