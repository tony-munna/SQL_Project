-- PROJECT ON ONLINE BOOKSTORE --

CREATE DATABASE Online_Bookstore;
USE Online_Bookstore;

-- Exercise 1: Creating Tables & Constraints (DDL) --

-- Task 1: Create Authors Table --
CREATE TABLE Authors (
author_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100) NOT NULL,
country VARCHAR(50)
);

-- Task 2: Create Books table with foreign key --
CREATE TABLE Books (
book_id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(150) NOT NULL,
price DECIMAL(8,2),
author_id INT, 
FOREIGN KEY (author_id) REFERENCES Authors(author_id)
);

-- Task 3: Create Customers Table --
CREATE TABLE Customers (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(100),
email VARCHAR(100) UNIQUE,
city VARCHAR(50)
);

-- Task 4: Create Orders Table --
CREATE TABLE Orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_id INT,
order_date DATE,
FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Task 5: Create Order_Items Table --
CREATE TABLE Order_Items (
item_id INT PRIMARY KEY AUTO_INCREMENT,
order_id INT,
book_id INT,
quantity INT,
FOREIGN KEY (order_id) REFERENCES Orders(order_id),
FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

ALTER TABLE Books ADD CONSTRAINT CHECK(price>0);
ALTER TABLE Books ADD COLUMN stock INT DEFAULT 0 CHECK(stock>=0);

-- Task 6: Payments Table --
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(8,2),
    payment_mode VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

INSERT INTO Payments (payment_id, order_id, amount, payment_mode) VALUES
(1, 1, 1300, 'UPI'),
(2, 2, 250, 'Card'),
(3, 3, 1050, 'Net Banking'),
(4, 4, 450, 'UPI'),
(5, 5, 400, 'Cash'),
(6, 6, 400, 'Card'),
(7, 7, 320, 'UPI'),
(8, 8, 280, 'Card'),
(9, 9, 600, 'Net Banking'),
(10, 10, 1200, 'UPI');



------------------------------------------------------------------------------------------------------------------------

-- Exercise 2: DML Operations & String Functions --

-- Task 1: Insert Sample Authors, Books, Customers, Orders, Order_items --

INSERT INTO Authors (author_id, name, country) VALUES
(1, 'J.K. Rowling', 'UK'),
(2, 'Chetan Bhagat', 'India'),
(3, 'George Orwell', 'UK'),
(4, 'Paulo Coelho', 'Brazil'),
(5, 'Dan Brown', 'USA'),
(6, 'R.K. Narayan', 'India'),
(7, 'J.R.R. Tolkien', 'UK'),
(8, 'Agatha Christie', 'UK'),
(9, 'Mark Twain', 'USA'),
(10, 'Leo Tolstoy', 'Russia');

INSERT INTO Books (book_id, title, price, author_id, stock) VALUES
(1, 'Harry Potter', 500, 1, 20),
(2, '2 States', 250, 2, 15),
(3, '1984', 300, 3, 10),
(4, 'The Alchemist', 350, 4, 25),
(5, 'The Da Vinci Code', 450, 5, 12),
(6, 'Malgudi Days', 200, 6, 18),
(7, 'The Hobbit', 400, 7, 14),
(8, 'Murder on the Orient Express', 320, 8, 9),
(9, 'Adventures of Tom Sawyer', 280, 9, 11),
(10, 'War and Peace', 600, 10, 7);



INSERT INTO Customers (customer_id, name, email, city) VALUES
(1, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi'),
(2, 'Sneha Reddy', 'sneha@gmail.com', 'Hyderabad'),
(3, 'Amit Verma', 'amit@gmail.com', 'Mumbai'),
(4, 'Priya Singh', 'priya@gmail.com', 'Chennai'),
(5, 'Kiran Kumar', 'kiran@gmail.com', 'Bangalore'),
(6, 'Anjali Mehta', 'anjali@gmail.com', 'Pune'),
(7, 'Rohit Das', 'rohit@gmail.com', 'Kolkata'),
(8, 'Neha Jain', 'neha@gmail.com', 'Jaipur'),
(9, 'Arjun Patel', 'arjun@gmail.com', 'Ahmedabad'),
(10, 'Meera Nair', 'meera@gmail.com', 'Kochi');

INSERT INTO Orders (order_id, customer_id, order_date) VALUES
(1, 1, '2026-01-01'),
(2, 2, '2026-01-03'),
(3, 3, '2026-01-05'),
(4, 4, '2026-01-07'),
(5, 5, '2026-01-09'),
(6, 6, '2026-01-10'),
(7, 7, '2026-01-12'),
(8, 8, '2026-01-15'),
(9, 9, '2026-01-18'),
(10, 10, '2026-01-20');

INSERT INTO Order_Items (item_id, order_id, book_id, quantity) VALUES
(1, 1, 1, 2),
(2, 1, 3, 1),
(3, 2, 2, 1),
(4, 3, 4, 3),
(5, 4, 5, 1),
(6, 5, 6, 2),
(7, 6, 7, 1),
(8, 7, 8, 2),
(9, 8, 9, 1),
(10, 9, 10, 1),
(11, 10, 1, 1),
(12, 10, 4, 2);

-- Task 2: Display uppercase book titles --

SELECT UPPER(title) AS Book_Title FROM Books;

-- Task 3: show the title length --

SELECT book_id, title, LENGTH(title) AS Title_length FROM Books;

-- Task 4: Concatenate title and price --

SELECT book_id, CONCAT(title, ' - RS. ', price) AS Book_Info FROM Books;

------------------------------------------------------------------------------------------------------------------------------

-- Exercise 3: Joins & Conditional Operators --

-- Task 1: List books with author names --
SELECT b.title, a.name FROM Books b JOIN Authors a ON b.author_id=a.author_id;

-- Task 2: Show customer Orders --

SELECT order_id, c.name, o.order_id FROM Customers c LEFT JOIN Orders o ON c.customer_id=o.customer_id; 

-- Task 3: Orders with quantity>1 --

SELECT * FROM Order_Items WHERE quantity>1;

-------------------------------------------------------------------------------------------------------------------------------

-- Exercise 4: Aggregate Functions, GROUP BY, HAVING, ORDER BY, LIMIT --

-- Task 1: Total books count and Average books price --
SELECT COUNT(*), AVG(price) FROM Books;

-- Task 2: Total quantity per order and orders with quantity greater than 2 --
SELECT order_id, SUM(quantity) AS total_quantity FROM Order_Items GROUP BY order_id HAVING total_quantity>2;

-- Task 3: Top 3 expensive books --
SELECT * FROM Books ORDER BY price DESC LIMIT 3;

------------------------------------------------------------------------------------------------------------------------------------

-- Exercise 5: Subqueries & JSON --

-- Task 1: Books priced above average --
SELECT * FROM Books WHERE price > (SELECT AVG(price) FROM Books);

-- Task 2: Customers who placed orders --
SELECT name FROM Customers WHERE customer_id IN (SELECT customer_id FROM Orders);

-- Task 3: Store JSON book metadata and insert JSON data, also extract JSON value  --
ALTER TABLE Books ADD COLUMN metadata JSON;

UPDATE Books 
SET metadata = JSON_OBJECT('genre', 'Fantasy','pages',350)
WHERE book_id=1;

SELECT JSON_EXTRACT(metadata, '$.genre') FROM Books;

-------------------------------------------------------------------------------------------------------------------------------------

-- Exercise 6: Stored Procedures & Triggers --

-- Task 1: procedure to get books by author --
CALL BooksAuthor(1);

-- Task 2: Trigger before inserting order item --
DELIMITER //
CREATE TRIGGER before_order_insert
BEFORE INSERT ON Order_Items
FOR EACH ROW
BEGIN
     IF NEW.quantity <=0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Quantity must be greater than zero';
	END IF;
END //
DELIMITER ;

INSERT INTO Order_Items(order_id, book_id, quantity) VALUES (1, 1, 5);

----------------------------------------------------------------------------------------------------------------------------------------

-- Exercise 7: --

-- Task 1: Total quantity ordered and formatted book info --

SELECT CONCAT(UPPER(b.title), ' (RS.', b.price, ')') AS book_info, SUM(oi.quantity) AS total_sold
FROM Books b 
JOIN Order_Items oi ON b.book_id = oi.book_id GROUP BY b.book_id ORDER BY total_sold DESC;

-- Task 2: Customers who ordered books above average price --

SELECT DISTINCT c.name, c.city FROM Customers c 
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Books b ON oi.book_id = b.book_id
WHERE b.price > (SELECT AVG(price) FROM Books);

-- Task 3: Extract JSON genre with book length --
SELECT b.title, LENGTH(b.title) AS title_length, JSON_EXTRACT(b.metadata, '$.genre') AS genre FROM Books b;

-- Task 4: Top 5 customers by total purchase quantity --
SELECT c.name, SUM(oi.quantity) AS total_books_purchased FROM Customers c 
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id HAVING total_books_purchased > 0 ORDER BY total_books_purchased DESC LIMIT 5;

-- Task 5: Books with remaining stock after orders --
SELECT b.title, b.stock - IFNULL(SUM(oi.quantity), 0) AS remaining_stock FROM Books b 
LEFT JOIN Order_Items oi ON b.book_id = oi.book_id GROUP BY b.book_id;

-- Task 6: Create a composite index on Order table --
CREATE INDEX idx_customer_date ON Orders(customer_id, order_date);
SHOW INDEX FROM Books;
