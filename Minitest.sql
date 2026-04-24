-- Tạo cơ sở dữ liệu
CREATE DATABASE ShopManager;
USE ShopManager;

-- Tạo bảng Categories (Danh mục sản phẩm)
CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- Tạo bảng Products (Sản phẩm)
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(15,2),
    stock INT,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);



-- Thêm dữ liệu

INSERT INTO Categories(category_id,category_name)
VALUES('1','Điện tử'),('2','Thời trang');

INSERT INTO Products(product_id,product_name,price,stock)
VALUES('1','iPhone15','25000000','10','1'),
('2','Samsung S23','20000000','5','1'),
('3','Áo sơ mi nam','500000','50','2'),
('4','Giày thể thao','1200000','20','2');

-- Cập nhật
UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';
-- Tăng số lượng tồn kho thêm 10 cho các sản phẩm thuộc danh mục "Điện tử"
UPDATE Products
SET stock = stock + 10
WHERE category_id = (
    SELECT category_id FROM Categories WHERE category_name = 'Điện tử'
);

-- Xóa
DELETE FROM Products
WHERE product_id = 4;
-- Xóa tất cả sản phẩm có giá nhỏ hơn 1,000,000
DELETE FROM Products
WHERE price < 1000000;

-- Truy vấn
-- Lấy tất cả sản phẩm trong bảng Products
SELECT * FROM Products;
-- Lấy danh sách sản phẩm có số lượng trong kho lớn hơn 15
SELECT * FROM Products
WHERE stock > 15;
-- Lấy sản phẩm có giá từ 1,000,000 đến 25,000,000
SELECT * FROM Products
WHERE price BETWEEN 1000000 AND 25000000;
-- Lấy sản phẩm không phải là "iPhone 15" và còn hàng trong kho
SELECT * FROM Products
WHERE product_name <> 'iPhone 15' AND stock > 0;
-- Lấy sản phẩm không thuộc danh mục 1 và có giá lớn hơn 500,000
SELECT * FROM Products
WHERE category_id <> 1 AND price > 500000;


