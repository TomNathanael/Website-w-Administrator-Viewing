CREATE DATABASE FitLab;
USE FitLab;


1. CREATE TABLE IF NOT EXISTS Contact_form_sub (
    contact_form_sub_ID INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(45) NOT NULL,
    last_name VARCHAR(45) NOT NULL,
    email VARCHAR(45) NOT NULL,
    message VARCHAR(255) NOT NULL,
    sub_date VARCHAR(45),
    Users_user_ID INT,
    FOREIGN KEY (Users_user_ID) REFERENCES Users(user_ID) ON DELETE CASCADE
    );
INSERT INTO `contact_form_sub` (`contact_form_sub_ID`, `first_name`, `last_name`, `email`, `message`, `sub_date`, `Users_user_ID`) VALUES
    (1, 'Jason Statham', '', 'jason.stathom@gmail.com', 'I have not received my items and its been 2 months.', '2025-04-21 19:14:48', NULL),


2. CREATE TABLE IF NOT EXISTS Orders (
    order_ID VARCHAR(10) PRIMARY KEY,
    total_cost VARCHAR(45) NOT NULL,
    order_date VARCHAR(45) NOT NULL,
    Users_user_ID INT,
    FOREIGN KEY (Shipping_ID) REFERENCES Shipping_and_Payment(Shipping_ID) ON DELETE CASCADE
    );
INSERT INTO `orders` (`order_ID`, `total_cost`, `order_date`, `Users_user_ID`) VALUES
    ('7206500429', '48.96', '2025-04-27 17:41:59', 2),
    ('9456582037', '56.96', '2025-05-04 20:09:15', 2);


3. CREATE TABLE IF NOT EXISTS Products (
    product_ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45) NOT NULL,
    description VARCHAR(45),
    price VARCHAR(45) NOT NULL,
    stock_quantity VARCHAR(45) NOT NULL,

    Orders_order_ID VARCHAR(10),
    FOREIGN KEY (Orders_order_ID) REFERENCES Orders(order_ID) ON DELETE SET NULL
    );
INSERT INTO `products` (`product_ID`, `name`, `description`, `price`, `image`, `stock_quantity`, `category`) VALUES
    (1, 'Choco Mint Whey Protein Powder', 'Delicious Choco Mint flavored whey protein', 20.99, 'products images/Choco Mint whey.png', 23, 'supplement'),
    (many more just example),


4. CREATE TABLE IF NOT EXISTS Shipping_and_Payment (
    Shipping_ID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(45) NOT NULL,
    phone_number VARCHAR(45) NOT NULL,
    address VARCHAR(255) NOT NULL,
    payment_type VARCHAR(45) NOT NULL,
    confirmation VARCHAR(45) NOT NULL,
    Orders_order_ID VARCHAR(10),
    FOREIGN KEY (Orders_order_ID) REFERENCES Orders(order_ID) ON DELETE CASCADE
    );
INSERT INTO `shipping_and_payment` (`Shipping_ID`, `name`, `phone_number`, `address`, `payment_type`, `confirmation`, `Orders_order_ID`) VALUES
    (5, 'Tom Nathanael Antoniraj', '0894451401', '2 Curragh Hall Green', 'paypal', 'confirmed', '7206500429'),
    (6, 'Tom Nathanael Antoniraj', '0894451401', '2 Curragh Hall Green', 'apple_pay', 'confirmed', '9456582037');


5. CREATE TABLE Users (
    user_ID INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL
    );
INSERT INTO `users` (`user_ID`, `email`, `password`) VALUES
    (2, 'tomnathanael10@gmail.com', '$2y$10$zO6lrC66goOYK7hctkvKKepve3S4IZPhMgSEDRk3V/fNhgIxCAM66');