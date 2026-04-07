CREATE DATABASE SMARTEATS;
USE SMARTEATS;
CREATE TABLE Users (
  user_id INT PRIMARY KEY,
  name VARCHAR(50),
  email VARCHAR(50),
  password VARCHAR(50),
  phone VARCHAR(15)
);

CREATE TABLE Restaurants (
  restaurant_id INT PRIMARY KEY,
  name VARCHAR(50),
  location VARCHAR(50),
  rating FLOAT
);

CREATE TABLE Food_Items (
  food_id INT PRIMARY KEY,
  name VARCHAR(100),
  price INT,
  category VARCHAR(50),
  restaurant_id INT,
  FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  user_id INT,
  total_amount INT,
  status VARCHAR(20),
  order_date DATE,
  FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Order_Items (
  order_item_id INT PRIMARY KEY,
  order_id INT,
  food_id INT,
  quantity INT,
  FOREIGN KEY (order_id) REFERENCES Orders(order_id),
  FOREIGN KEY (food_id) REFERENCES Food_Items(food_id)
);

CREATE TABLE Reviews (
  review_id INT PRIMARY KEY,
  user_id INT,
  food_id INT,
  rating INT,
  comment VARCHAR(255),
  FOREIGN KEY (user_id) REFERENCES Users(user_id),
  FOREIGN KEY (food_id) REFERENCES Food_Items(food_id)
);

CREATE TABLE Cart (
  cart_id INT PRIMARY KEY,
  user_id INT,
  FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Cart_Items (
  cart_item_id INT PRIMARY KEY,
  cart_id INT,
  food_id INT,
  quantity INT,
  FOREIGN KEY (cart_id) REFERENCES Cart(cart_id),
  FOREIGN KEY (food_id) REFERENCES Food_Items(food_id)
);

INSERT INTO Users VALUES
(1,'Amit','amit@gmail.com','pass123','9876543210'),
(2,'Riya','riya@gmail.com','pass123','9876501234'),
(3,'Karan','karan@gmail.com','pass123','9123456789'),
(4,'Sneha','sneha@gmail.com','pass123','9988776655'),
(5,'Rahul','rahul@gmail.com','pass123','9000012345'),
(6,'Neha','neha@gmail.com','pass123','9111122222'),
(7,'Arjun','arjun@gmail.com','pass123','9222233333'),
(8,'Priya','priya@gmail.com','pass123','9333344444'),
(9,'Vikas','vikas@gmail.com','pass123','9444455555'),
(10,'Anjali','anjali@gmail.com','pass123','9555566666');

INSERT INTO Restaurants VALUES
(1,'Pizza Palace','Pune',4.5),
(2,'Spice Villa','Mumbai',4.6),
(3,'Biryani Kingdom','Hyderabad',4.7),
(4,'Sushi Studio','Delhi',4.3),
(5,'Dessert Dreamz','Pune',4.4),
(6,'South Delights','Chennai',4.5),
(7,'Burger Bros','Pune',4.2),
(8,'Cafe Coffee','Pune',4.1),
(9,'Chinese Wok','Bangalore',4.0),
(10,'Fast Feast','Pune',4.0);

INSERT INTO Food_Items VALUES
(1,'Spicy Margherita Pizza',299,'Pizza',1),
(2,'Butter Chicken',249,'Main Course',2),
(3,'Veg Biryani',199,'Rice',3),
(4,'Sushi Roll',399,'Japanese',4),
(5,'Chocolate Cake',149,'Dessert',5),
(6,'Chettinad Chicken Curry',219,'Main Course',2),
(7,'Kerala Fish Curry',239,'Main Course',2),
(8,'Payasam',79,'Dessert',5),
(9,'Filter Coffee',49,'Drink',6),
(10,'Tender Coconut Water',69,'Drink',6);

INSERT INTO Orders VALUES
(1,1,299,'Delivered','2025-01-01'),
(2,2,249,'Preparing','2025-01-02'),
(3,3,199,'Delivered','2025-01-03'),
(4,4,399,'Cancelled','2025-01-04'),
(5,5,149,'Delivered','2025-01-05'),
(6,6,219,'Preparing','2025-01-06'),
(7,7,239,'Delivered','2025-01-07'),
(8,8,79,'Preparing','2025-01-08'),
(9,9,49,'Delivered','2025-01-09'),
(10,10,69,'Delivered','2025-01-10');

INSERT INTO Order_Items VALUES
(1,1,1,1),
(2,2,2,1),
(3,3,3,1),
(4,4,4,1),
(5,5,5,1),
(6,6,6,1),
(7,7,7,1),
(8,8,8,1),
(9,9,9,2),
(10,10,10,1);

INSERT INTO Reviews VALUES
(1,1,1,5,'Amazing Pizza'),
(2,2,2,4,'Very tasty'),
(3,3,3,5,'Loved Biryani'),
(4,4,4,3,'Average Sushi'),
(5,5,5,5,'Best Cake'),
(6,6,6,4,'Spicy and good'),
(7,7,7,5,'Excellent curry'),
(8,8,8,4,'Nice dessert'),
(9,9,9,5,'Perfect coffee'),
(10,10,10,4,'Refreshing drink');

INSERT INTO Cart VALUES
(1,1),(2,2),(3,3),(4,4),(5,5),
(6,6),(7,7),(8,8),(9,9),(10,10);

INSERT INTO Cart_Items VALUES
(1,1,1,2),
(2,2,2,1),
(3,3,3,1),
(4,4,4,2),
(5,5,5,1),
(6,6,6,2),
(7,7,7,1),
(8,8,8,1),
(9,9,9,2),
(10,10,10,1);

SELECT f.name, SUM(oi.quantity) AS total_sales
FROM Order_Items oi
JOIN Food_Items f ON oi.food_id = f.food_id
GROUP BY f.name
ORDER BY total_sales DESC;

SELECT u.name, f.name, oi.quantity
FROM Users u
JOIN Orders o ON u.user_id = o.user_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Food_Items f ON oi.food_id = f.food_id;

SELECT r.name, COUNT(f.food_id) AS total_items
FROM Restaurants r
JOIN Food_Items f ON r.restaurant_id = f.restaurant_id
GROUP BY r.name;

SELECT f.name, AVG(r.rating) AS avg_rating
FROM Food_Items f
JOIN Reviews r ON f.food_id = r.food_id
GROUP BY f.name;

SELECT SUM(total_amount) AS Total_Revenue
FROM Orders;

SELECT f.name, AVG(r.rating) AS avg_rating
FROM Food_Items f
JOIN Reviews r ON f.food_id = r.food_id
GROUP BY f.name
ORDER BY avg_rating DESC;

UPDATE Orders
SET status = 'Delivered'
WHERE order_id = 2;

SELECT * FROM Restaurants
WHERE location = 'Pune';

SELECT user_id, COUNT(*) AS total_orders
FROM Orders
GROUP BY user_id;

SELECT food_id, SUM(quantity) AS total_ordered
FROM Order_Items
GROUP BY food_id
ORDER BY total_ordered DESC;