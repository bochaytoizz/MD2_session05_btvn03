CREATE SCHEMA Session5_btvn03;
USE Session5_btvn03;

CREATE TABLE products(
`product_id` INT AUTO_INCREMENT PRIMARY KEY,
`product_name` VARCHAR(50),
`category` VARCHAR(20),
`price` FLOAT
);

-- Hiển thị các sản phẩm có: giá cao hơn giá trung bình của tất cả sản phẩm
SELECT * FROM product
WHERE price > ALL (
SELECT AVG(price) FROM product
);

-- Hiển thị sản phẩm có: giá cao nhất trong từng loại sản phẩm
SELECT * FROM product
WHERE price = (
SELECT MAX(price) FROM product
);

-- Hiển thị các sản phẩm thuộc loại: có ít nhất một sản phẩm giá trên 20.000.000
SELECT * FROM product
WHERE price > 20000000;
