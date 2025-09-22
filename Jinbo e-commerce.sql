-- database created 
CREATE DATABASE IF NOT EXISTS Jinbo;

-- Use Database Jinbo
USE Jinbo;

/*Creating the Tables in the Database*/
-- Customers Table
CREATE TABLE IF NOT EXISTS Customers(
User_id INT PRIMARY KEY AUTO_INCREMENT,
FName VARCHAR(255) NOT NULL,
LName VARCHAR(255) NOT NULL,
Email VARCHAR(255) NOT NULL,
Password VARCHAR(50) NOT NULL,
Phone_number VARCHAR(20) UNIQUE ,
Address VARCHAR (255),
City VARCHAR (255),
State VARCHAR (255),
Country VARCHAR (255)
);

-- Categories Table
CREATE TABLE IF NOT EXISTS Categories(
Categories_id INT PRIMARY KEY AUTO_INCREMENT,
Categories_name VARCHAR (255) NOT NULL
);

-- Product Table
CREATE TABLE IF NOT EXISTS Products(
Product_id VARCHAR (10) PRIMARY key,
Product_name VARCHAR (255) NOT NULL,
Categories_id INT,
Description VARCHAR (255),
Price_each INT NOT NULL,
Stock_quntity INT,
FOREIGN KEY (Categories_id) REFERENCES Categories(Categories_id) 
);

-- Orders Table
CREATE TABLE IF NOT EXISTS Orders (
Orders_id INT PRIMARY KEY AUTO_INCREMENT,
Status VARCHAR (255),
User_id INT,
Orders_date DATE DEFAULT (CURRENT_DATE),
FOREIGN KEY (User_id) REFERENCES Customers(User_id) 
);

-- Orders_item Table
CREATE TABLE IF NOT EXISTS Orders_item (
Orders_itemid INT PRIMARY KEY AUTO_INCREMENT,
User_id INT,
Product_id VARCHAR(10),
Quantity INT (20),
Amount INT (20),
FOREIGN KEY (User_id) REFERENCES Customers(User_id),
FOREIGN KEY (Product_id) REFERENCES Products(Product_id) 
);

-- Payments Table
CREATE TABLE IF NOT EXISTS Payments (
Payment_id INT PRIMARY KEY AUTO_INCREMENT,
Orders_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
items_id int,
FOREIGN KEY (items_id) REFERENCES Orders_item(Orders_itemid) 
);


/* insecting some values to the database Jinbo*/
-- insecting to Customers
INSERT INTO Customers (FName, LName, Email, Password, Phone_number, Address, City, State, Country)
VALUES
('Aisha', 'Bello', 'aisha.bello@example.com', 'pass123', '08012345678', '12 Unity Road', 'Lagos', 'Lagos', 'Nigeria'),
('Usman', 'Olawale', 'usman.ola@example.com', 'mypassword', '08123456789', '45 Market Street', 'Ibadan', 'Oyo', 'Nigeria'),
('Maryam', 'Yusuf', 'maryam.yusuf@example.com', 'securepass', '09098765432', '7 Broad Avenue', 'Abuja', 'FCT', 'Nigeria'),
('Kehinde', 'Adeyemi', 'kehinde.adeyemi@example.com', 'qwerty12', '07034567891', '23 Palm Close', 'Abeokuta', 'Ogun', 'Nigeria'),
('Fatima', 'Suleiman', 'fatima.suleiman@example.com', 'welcome1', '08055667788', '9 Ring Road', 'Kano', 'Kano', 'Nigeria'),
('John', 'Okoro', 'john.okoro@example.com', 'letmein', '08166778899', '33 New Layout', 'Enugu', 'Enugu', 'Nigeria');

-- inserting values to categories 
INSERT INTO Categories (Categories_name)
VALUES ('Electronics'), ('Clothing'), ('Books');

-- inserting values to product
INSERT INTO Products (Product_id, Product_name, Categories_id, Description, Price_each, Stock_quntity)
VALUES
('P001', 'Samsung Galaxy S23', 1, 'Smartphone with 128GB storage', 450000, 15),
('P002', 'Dell Inspiron 15', 1, '15-inch laptop with Intel i7', 550000, 10),
('P003', 'Men T-Shirt', 2, '100% Cotton round-neck T-shirt', 5000, 50),
('P004', 'Women Handbag', 2, 'Leather handbag with long strap', 15000, 25),
('P005', 'Royal Can Food Pack', 3, 'Pack of canned cat food (12 pcs)', 12000, 40),
('P006', 'Rice 50kg Bag', 3, 'Premium quality Nigerian rice', 35000, 20),
('P007', 'Python Programming Book', 3, 'Beginner to advanced programming guide', 8000, 30),
('P008', 'Wooden Study Table', 3, 'Brown wooden table with drawers', 40000, 8);

-- inserting values to Orders table
INSERT INTO Orders (Status, User_id)
VALUES
('Pending', 1),
('Completed', 2),
('Shipped', 3),
('Pending', 4),
('Cancelled', 5),
('Completed', 6);

-- inserting values to Orders_item table
INSERT INTO Orders_item (User_id, Product_id, Quantity, Amount)
VALUES
(1, 'P001', 1, 450000), 
(1, 'P003', 2, 10000),    
(2, 'P006', 1, 35000),  
(3, 'P004', 1, 15000),   
(4, 'P007', 2, 16000),  
(5, 'P002', 1, 550000),   
(6, 'P008', 1, 40000); 

-- inserting values to Payments table
INSERT INTO Payments (items_id)
VALUES
(1), 
(2), 
(3), 
(4),  
(5),  
(6),
(7); 

