-- ============================================================================
-- Little Lemon Database Schema & Sample Data
-- ============================================================================

DROP DATABASE IF EXISTS LittleLemonDB;
CREATE DATABASE LittleLemonDB CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE LittleLemonDB;

-- 1. Customers Table
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    ContactNumber VARCHAR(50) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    City VARCHAR(100),
    Country VARCHAR(100)
);

-- 2. Staff Table
CREATE TABLE Staff (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL
);

-- 3. MenuItems Table
CREATE TABLE MenuItems (
    MenuItemID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    StarterName VARCHAR(100) NOT NULL,
    DesertName VARCHAR(100) NOT NULL,
    Drink VARCHAR(100) NOT NULL,
    Sides VARCHAR(100) NOT NULL
);

-- 4. Menus Table
CREATE TABLE Menus (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    MenuItemID INT NOT NULL,
    MenuName VARCHAR(100) NOT NULL,
    Cuisine VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_menus_menuitem
        FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- 5. Bookings Table
CREATE TABLE Bookings (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID INT NOT NULL,
    StaffID INT,
    CONSTRAINT fk_bookings_customer
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_bookings_staff
        FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- 6. Orders Table
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATE NOT NULL,
    Quantity INT NOT NULL,
    TotalCost DECIMAL(10, 2) NOT NULL,
    Discount DECIMAL(10, 2) DEFAULT 0.00,
    CustomerID INT NOT NULL,
    MenuID INT NOT NULL,
    BookingID INT,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_orders_menu
        FOREIGN KEY (MenuID) REFERENCES Menus(MenuID)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_orders_booking
        FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID)
        ON DELETE SET NULL ON UPDATE CASCADE
);

-- 7. OrderDeliveryStatus Table
CREATE TABLE OrderDeliveryStatus (
    DeliveryID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    DeliveryDate DATE,
    DeliveryStatus VARCHAR(50) NOT NULL DEFAULT 'Pending',
    DeliveryCost DECIMAL(10, 2) DEFAULT 0.00,
    CONSTRAINT fk_delivery_order
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON DELETE CASCADE ON UPDATE CASCADE
);

-- ============================================================================
-- Sample Test Data
-- ============================================================================

INSERT INTO Customers (CustomerID, FullName, ContactNumber, Email, City, Country) VALUES
(1, 'Laney Fadden', '+1-555-0101', 'laney.fadden@example.com', 'Sacramento', 'United States'),
(2, 'Giacopo Bramich', '+1-555-0102', 'giacopo.bramich@example.com', 'Rome', 'Italy'),
(3, 'Lia Bonar', '+1-555-0103', 'lia.bonar@example.com', 'Lima', 'Peru'),
(4, 'Merrill Baudon', '+1-555-0104', 'merrill.baudon@example.com', 'Tokyo', 'Japan'),
(5, 'Tasia Fautly', '+1-555-0105', 'tasia.fautly@example.com', 'Athens', 'Greece');

INSERT INTO Staff (StaffID, FullName, Role, Salary) VALUES
(1, 'Mario Gollini', 'Manager', 70000.00),
(2, 'Adrian Gollini', 'Assistant Manager', 65000.00),
(3, 'Giorgos Dioudis', 'Head Chef', 50000.00),
(4, 'Fatma Kaya', 'Assistant Chef', 45000.00),
(5, 'Elena Salvai', 'Head Waiter', 40000.00);

INSERT INTO MenuItems (MenuItemID, CourseName, StarterName, DesertName, Drink, Sides) VALUES
(1, 'Greek salad', 'Olives', 'Greek yoghurt', 'Athens White wine', 'Tapas'),
(2, 'Bean soup', 'Flatbread', 'Ice cream', 'Corfu Red Wine', 'Potato salad'),
(3, 'Pizza', 'Minestrone', 'Cheesecake', 'Italian Coffee', 'Bruschetta'),
(4, 'Carbonara', 'Tomato bread', 'Affogato', 'Roma Red wine', 'Focaccia'),
(5, 'Kabasa', 'Falafel', 'Turkish yoghurt', 'Ankara White Wine', 'Meatballs');

INSERT INTO Menus (MenuID, MenuItemID, MenuName, Cuisine, Price) VALUES
(1, 1, 'Moussaka & Salad', 'Greek', 187.50),
(2, 2, 'Tuscan Feast', 'Italian', 352.50),
(3, 3, 'Neapolitan Classic', 'Italian', 112.50),
(4, 4, 'Istanbul Grill', 'Turkish', 330.00),
(5, 5, 'Aegean Special', 'Greek', 480.00);

INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID, StaffID) VALUES
(1, '2022-10-10', 5, 1, 1),
(2, '2022-11-12', 3, 3, 2),
(3, '2022-10-11', 2, 2, 5),
(4, '2022-10-13', 2, 1, 5);

INSERT INTO Orders (OrderID, OrderDate, Quantity, TotalCost, Discount, CustomerID, MenuID, BookingID) VALUES
(1, '2022-10-10', 2, 375.00, 20.00, 1, 1, 1),
(2, '2022-11-12', 1, 352.50, 15.00, 3, 2, 2),
(3, '2022-10-11', 3, 337.50, 10.52, 2, 3, 3),
(4, '2022-10-13', 3, 990.00, 11.23, 1, 4, 4),
(5, '2022-10-15', 2, 960.00, 51.05, 5, 5, NULL);

INSERT INTO OrderDeliveryStatus (DeliveryID, OrderID, DeliveryDate, DeliveryStatus, DeliveryCost) VALUES
(1, 1, '2022-10-10', 'Delivered', 0.00),
(2, 2, '2022-11-12', 'Delivered', 0.00),
(3, 3, '2022-10-11', 'Delivered', 0.00),
(4, 4, '2022-10-13', 'In Progress', 0.00),
(5, 5, '2022-10-15', 'Delivered', 63.64);

-- ============================================================================
-- Views & Analytical Queries
-- ============================================================================

CREATE OR REPLACE VIEW OrdersView AS
SELECT OrderID, Quantity, TotalCost AS Cost
FROM Orders
WHERE Quantity > 2;
