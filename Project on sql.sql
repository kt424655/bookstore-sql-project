--Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
    Books_ID SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_year INT,
	Price NUMERIC(10,2),
	Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE Customers(
    Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone_no VARCHAR(30),
	City_name VARCHAR(50),
	Country_name VARCHAR(200)
);

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
    Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Books_ID INT REFERENCES Books(Books_ID),
	Order_date DATE,
	Quantity INT,
	Total_amount NUMERIC(10,2)
);

SELECT * FROM Customers;
SELECT * FROM Books;
SELECT * FROM Orders;

--1. Retrieve all books in the 'Fiction' genre :

SELECT * FROM Books
WHERE genre='Fiction';

--2. Find books published after the year 2002 :

SELECT * FROM Books
WHERE Published_year>2002;

--3. list all customers from the india : 
SELECT * FROM Customers
WHERE Country_name = 'India';

-- 4. Show orders placed in november 2023 : 
SELECT * FROM Orders
WHERE Order_date BETWEEN '2023-11-01' AND '2023-11-30';

--5. Retrieve the total stock of books available : 
SELECT SUM(Stock) AS Total_stocks
FROM Books;

--6 Find the details of the most expensive books : 
SELECT * FROM Books
ORDER BY Price DESC
LIMIT 1;

--7. Show all customers who ordered more than 2 quantity of a books : 
SELECT * FROM Orders
WHERE Quantity>2;

--8 Retrieve all oreder where the total amount exceeds 40 : 
SELECT * FROM Orders
WHERE Total_amount>40;

--9. List all genre available in the books table : 
SELECT DISTINCT genre FROM Books;

--10. Find the books with a lowest stock : 
SELECT * FROM Books
ORDER BY Stock
LIMIT 1;

--11. Calculate the total revenue generated from all orders : 
SELECT SUM(Total_amount) AS total_revenue FROM Orders;

--Advance questions

--1. Retrieve the total number of books sold for each genre : 
SELECT b.Genre,SUM(o.Quantity) AS Total_book_sold
FROM Orders o
JOIN Books b on o.Books_ID = b.Books_ID
GROUP BY b.Genre;

--2. Find the average price of books in the fantasy genre :
SELECT AVG(Price) AS Averang_price
FROM Books
WHERE Genre = 'Fantasy';

--3. List customer who have placed at least 3 orders : 
SELECT o.Customer_ID,C.Name, COUNT(o.Order_ID) AS Order_count
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY o.Customer_ID , c.Name
HAVING COUNT (Order_ID) >=3;

--4. Find the most frequently ordered books :
SELECT o.Books_ID,b.Title, COUNT(o.Order_ID) AS Order_count
FROM Orders o 
JOIN Books b ON o.Books_ID = b.Books_ID
GROUP BY o.Books_ID , b.Title
ORDER BY Order_count DESC;

--5. Show the top 3 most expensive books of 'Fantasy' Genre : 
SELECT * FROM Books
WHERE Genre = 'Fantasy'
ORDER BY Price DESC LIMIT 3;

--6. Retrieve the total quantity of books sold by each author : 
SELECT b.Author, SUM(o.Quantity) AS Total_books_sold
FROM Orders o 
JOIN Books b ON o.Books_ID = b.Books_ID
GROUP BY b.Author;

--7. List the cities where customers who spent over 50 are located : 
SELECT DISTINCT c.City_name , Total_amount
FROM Orders o 
JOIN Customers c ON o.Customer_ID = c.Customer_ID
WHERE o.Total_amount > 50;

--8. Find the customers who soent the most on orders : 
SELECT c.Customer_ID, c.name, SUM(o.Total_amount) AS Total_spent
FROM Orders o 
JOIN Customers c ON c.Customer_ID = o.Customer_ID
GROUP BY c.Customer_ID, c.name
ORDER BY Total_spent DESC;

--9. Calculate the stock remaining after fulfilling all orders : 
SELECT b.Books_ID, b.Title, b.Stock, COALESCE(SUM(o.Quantity),0) AS Order_quantity,
b.Stock - COALESCE(SUM(o.Quantity),0) AS Remaining_quantity
FROM Books b 
LEFT JOIN Orders o ON o.Order_ID = b.Books_ID
GROUP BY b.Books_ID ORDER BY Books_ID;















