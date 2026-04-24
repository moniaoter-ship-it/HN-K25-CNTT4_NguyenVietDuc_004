CREATE DATABASE hackathon;
USE hackathon;

CREATE TABLE Customer (
    cos_id VARCHAR(5) PRIMARY KEY,
    cos_FullName VARCHAR(100) NOT NULL,
    cos_Email VARCHAR(100) NOT NULL UNIQUE,
    cos_phone VARCHAR(15) NOT NULL UNIQUE,
    cos_address VARCHAR(255) NOT NULL
);

CREATE TABLE Product (
    Pro_id VARCHAR(5) PRIMARY KEY,
    Pro_FullName VARCHAR(100) NOT NULL,
    Pro_price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE Orders (
    ord_id INT PRIMARY KEY AUTO_INCREMENT,
    cos_id VARCHAR(10),
    Pro_id VARCHAR(10),
    ord_date DATE NOT NULL,
    ord_quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    
    FOREIGN KEY (cos_id) REFERENCES Customer(cos_id),
    FOREIGN KEY (Pro_id) REFERENCES Product(Pro_id)
);

CREATE TABLE Payment (
    pay_id INT PRIMARY KEY AUTO_INCREMENT,
    ord_id INT,
    pay_method VARCHAR(50) NOT NULL,
    pay_date DATE NOT NULL,
    pay_status VARCHAR(50) NOT NULL,

    FOREIGN KEY (ord_id) REFERENCES Orders(ord_id)
);


-- Customer
INSERT INTO Customer VALUES
('C001', 'Nguyen Anh Tu', 'tu.nguyen@example.com', '0987654321', 'Hanoi'),
('C002', 'Tran Thi Mai', 'mai.tran@example.com', '0987654322', 'HCM'),
('C003', 'Le Minh Hoang', 'hoang.le@example.com', '0987654323', 'Danang'),
('C004', 'Pham Hoang Nam', 'nam.pham@example.com', '0987654324', 'Hue'),
('C005', 'Vu Minh Thu', 'thu.vu@example.com', '0987654325', 'Hai Phong');

-- Product
INSERT INTO Product VALUES
('P001', 'Laptop DELL', 15000.00, 'Electronics', 10),
('P002', 'iPhone 15', 20000.00, 'Electronics', 5),
('P003', 'T-Shirt', 200.00, 'Clothing', 50),
('P004', 'Running Shoes', 1500.00, 'Footwear', 20),
('P005', 'Table Lamp', 500.00, 'Furniture', 15);

-- Orders
INSERT INTO Orders (cos_id, Pro_id, ord_date, ord_quantity, total_amount) VALUES
('C001', 'P001', '2025-06-01', 1, 15000.00),
('C002', 'P003', '2025-06-02', 2, 400.00),
('C003', 'P002', '2025-06-03', 1, 20000.00),
('C004', 'P004', '2025-06-04', 1, 1500.00),
('C005', 'P005', '2025-06-05', 2, 1000.00);

-- Payment
INSERT INTO Payment (ord_id, pay_method, pay_date, pay_status) VALUES
(1, 'Banking', '2025-06-01', 'Paid'),
(2, 'Cash', '2025-06-02', 'Paid'),
(3, 'Credit Card', '2025-06-03', 'Paid'),
(4, 'Banking', '2025-06-04', 'Pending'),
(5, 'Credit Card', '2025-06-05', 'Paid');

UPDATE Customer
SET cos_phone = '0999888777'
WHERE cos_id = 'C001';

UPDATE Product
SET stock_quantity = stock_quantity + 50,
    Pro_price = Pro_price * 1.1
WHERE Pro_id = 'P003';

DELETE FROM Payment
WHERE pay_status = 'Pending'
  AND pay_method = 'Banking';

SELECT Pro_id, Pro_FullName, Pro_price
FROM Product
WHERE category = 'Electronics'
  AND Pro_price > 10000;

SELECT cos_FullName, cos_Email, cos_address
FROM Customer
WHERE cos_FullName LIKE 'Nguyen%';

SELECT ord_id, ord_date, total_amount
FROM Orders
ORDER BY total_amount DESC;