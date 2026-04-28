DROP DATABASE IF EXISTS ShopManager;
CREATE DATABASE ShopManager;
USE ShopManager;

-- Categories
CREATE TABLE Categories(
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

-- Products
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(15,0) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0),
    category_id INT,
    FOREIGN KEY (category_id)
        REFERENCES Categories(category_id)
        ON DELETE SET NULL
);

INSERT INTO Categories (category_name) VALUES
('Điện tử'),
('Thời trang');

INSERT INTO Products (product_name, price, stock, category_id) VALUES
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);

UPDATE Products
SET price = 26000000
WHERE product_id = 1;

UPDATE Products
SET stock = stock + 10
WHERE category_id = (
    SELECT category_id FROM Categories
    WHERE category_name = 'Điện tử'
);

DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000 AND product_id > 0;

SELECT * FROM Products;

SELECT * FROM Products
WHERE stock > 15;


