-- ==========================================================
-- DATABASE CREATION
-- ==========================================================
DROP DATABASE IF EXISTS RoboticsInventorySystem;
CREATE DATABASE RoboticsInventorySystem;
USE RoboticsInventorySystem;

-- ==========================================================
-- TABLE CREATION
-- ==========================================================
-- Customers
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Industry VARCHAR(100),
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20)
);

-- Suppliers
CREATE TABLE Suppliers (
    SupplierID INT AUTO_INCREMENT PRIMARY KEY,
    SupplierName VARCHAR(100) NOT NULL,
    ContactEmail VARCHAR(100) UNIQUE NOT NULL
);

-- Parts
CREATE TABLE Parts (
    PartID INT AUTO_INCREMENT PRIMARY KEY,
    PartName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    Cost DECIMAL(10,2) NOT NULL,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
);

-- Robots
CREATE TABLE Robots (
    RobotID INT AUTO_INCREMENT PRIMARY KEY,
    ModelName VARCHAR(100) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Cost DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Available'
);

-- Warehouses
CREATE TABLE Warehouses (
    WarehouseID INT AUTO_INCREMENT PRIMARY KEY,
    Location VARCHAR(100) NOT NULL,
    Capacity INT NOT NULL
);

-- Orders
CREATE TABLE Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) DEFAULT 0,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

-- OrderDetails (junction table Orders–Robots)
CREATE TABLE OrderDetails (
    OrderDetailID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    RobotID INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (RobotID) REFERENCES Robots(RobotID)
);

-- Shipments
CREATE TABLE Shipments (
    ShipmentID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    WarehouseID INT NOT NULL,
    ShipDate DATE NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (WarehouseID) REFERENCES Warehouses(WarehouseID)
);

-- Technicians
CREATE TABLE Technicians (
    TechnicianID INT AUTO_INCREMENT PRIMARY KEY,
    TechName VARCHAR(100) NOT NULL,
    Skill VARCHAR(100)
);

-- MaintenanceRecords
CREATE TABLE MaintenanceRecords (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    RobotID INT NOT NULL,
    MaintenanceDate DATE NOT NULL,
    IssueDescription TEXT,
    TechnicianID INT,
    FOREIGN KEY (RobotID) REFERENCES Robots(RobotID),
    FOREIGN KEY (TechnicianID) REFERENCES Technicians(TechnicianID)
);

-- RobotParts (junction Robots–Parts)
CREATE TABLE RobotParts (
    RobotID INT NOT NULL,
    PartID INT NOT NULL,
    PRIMARY KEY (RobotID, PartID),
    FOREIGN KEY (RobotID) REFERENCES Robots(RobotID),
    FOREIGN KEY (PartID) REFERENCES Parts(PartID)
);

-- TechMaintenance (junction Technicians–MaintenanceRecords)
CREATE TABLE TechMaintenance (
    TechnicianID INT NOT NULL,
    RecordID INT NOT NULL,
    PRIMARY KEY (TechnicianID, RecordID),
    FOREIGN KEY (TechnicianID) REFERENCES Technicians(TechnicianID),
    FOREIGN KEY (RecordID) REFERENCES MaintenanceRecords(RecordID)
);

-- ==========================================================
-- INDEXES
-- ==========================================================
CREATE INDEX idx_robot_model ON Robots(ModelName);
SHOW INDEXES FROM Robots;

CREATE INDEX idx_orders_customer ON Orders(CustomerID);
SHOW INDEXES FROM Orders;

CREATE INDEX idx_shipments_order ON Shipments(OrderID);
SHOW INDEXES FROM Shipments;


CREATE INDEX idx_order_date ON Orders(OrderDate);

-- ==========================================================
-- SAMPLE DATA
-- ==========================================================
-- Suppliers
INSERT INTO Suppliers (SupplierName, ContactEmail) VALUES
('Alpha Supplies', 'alpha@supplies.com'),
('Beta Components', 'beta@comp.com'),
('Gamma Industries', 'gamma@ind.com'),
('Delta Robotics', 'delta@robot.com'),
('Epsilon Tech', 'epsilon@tech.com');

-- Parts
INSERT INTO Parts (PartName, Category, Cost, SupplierID) VALUES
('Servo Motor', 'Motor', 150.00, 1),
('Sensor Pack', 'Electronics', 200.00, 2),
('AI Chip', 'Processor', 500.00, 3),
('Hydraulic Arm', 'Mechanical', 800.00, 4),
('Camera Module', 'Optics', 300.00, 5),
('Battery Pack', 'Power', 400.00, 1),
('Wheels Set', 'Mobility', 250.00, 2),
('Lidar System', 'Navigation', 600.00, 3),
('Cooling Fan', 'Accessories', 50.00, 4),
('Display Unit', 'Interface', 180.00, 5);

-- Customers
INSERT INTO Customers (Name, Industry, Email, Phone) VALUES
('TechCorp Ltd', 'Manufacturing', 'contact@techcorp.com', '111-222-333'),
('MediCare Inc', 'Healthcare', 'info@medicare.com', '222-333-444'),
('AgriWorld', 'Agriculture', 'sales@agriworld.com', '333-444-555'),
('SafeHome Ltd', 'Security', 'support@safehome.com', '444-555-666'),
('EduGlobal', 'Education', 'admin@eduglobal.com', '555-666-777');

-- Robots
INSERT INTO Robots (ModelName, Category, Cost, Status) VALUES
('Atlas-X1', 'Humanoid', 50000.00, 'Available'),
('MediBot', 'Medical', 40000.00, 'Available'),
('AgriDroid', 'Agriculture', 30000.00, 'Sold'),
('GuardRover', 'Security', 35000.00, 'Available'),
('TutorBot', 'Education', 25000.00, 'In Maintenance');

-- Warehouses
INSERT INTO Warehouses (Location, Capacity) VALUES
('New York', 500),
('Los Angeles', 400),
('Chicago', 300);

-- Orders
INSERT INTO Orders (CustomerID, OrderDate) VALUES
(1, '2025-01-15'),
(2, '2025-02-10'),
(3, '2025-02-25'),
(4, '2025-03-01'),
(5, '2025-03-05');

-- OrderDetails
INSERT INTO OrderDetails (OrderID, RobotID, Quantity) VALUES
(1, 1, 2),
(2, 2, 1),
(3, 3, 3),
(4, 4, 1),
(5, 5, 2);

-- Shipments
INSERT INTO Shipments (OrderID, WarehouseID, ShipDate) VALUES
(1, 1, '2025-01-20'),
(2, 2, '2025-02-15'),
(3, 3, '2025-02-28'),
(4, 1, '2025-03-03'),
(5, 2, '2025-03-08');

-- Technicians
INSERT INTO Technicians (TechName, Skill) VALUES
('Alice Johnson', 'AI Systems'),
('Bob Smith', 'Mechanical Repairs'),
('Charlie Green', 'Sensors'),
('Diana King', 'Power Systems'),
('Ethan White', 'Navigation');

-- MaintenanceRecords
INSERT INTO MaintenanceRecords (RobotID, MaintenanceDate, IssueDescription, TechnicianID) VALUES
(5, '2025-02-01', 'Battery issue detected', 4),
(1, '2025-02-15', 'Sensor recalibration needed', 3);

-- RobotParts
INSERT INTO RobotParts (RobotID, PartID) VALUES
(1, 1), (1, 2), (1, 3),
(2, 2), (2, 5),
(3, 6), (3, 7),
(4, 4), (4, 9),
(5, 3), (5, 10);

-- TechMaintenance
INSERT INTO TechMaintenance (TechnicianID, RecordID) VALUES
(1, 2), (3, 1), (4, 1);

-- ==========================================================
-- VIEWS
-- ==========================================================
CREATE VIEW CustomerOrderSummary AS
SELECT c.Name AS CustomerName, SUM(od.Quantity) AS TotalRobotsOrdered
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
GROUP BY c.Name;

SELECT * FROM CustomerOrderSummary;

CREATE VIEW MonthlySalesTrend AS
SELECT DATE_FORMAT(o.OrderDate, '%Y-%m') AS Month, SUM(od.Quantity * r.Cost) AS TotalSales
FROM Orders o
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Robots r ON od.RobotID = r.RobotID
GROUP BY Month
ORDER BY Month;
SELECT * FROM roboticsinventorysystem.monthlysalestrend;

CREATE VIEW TopOrderedRobots AS
SELECT r.ModelName, SUM(od.Quantity) AS TotalOrdered
FROM Robots r
JOIN OrderDetails od ON r.RobotID = od.RobotID
GROUP BY r.ModelName
ORDER BY TotalOrdered DESC;

SELECT * FROM roboticsinventorysystem.toporderedrobots;

CREATE VIEW RobotMaintenanceHistory AS
SELECT r.ModelName, COUNT(m.RecordID) AS MaintenanceCount
FROM Robots r
LEFT JOIN MaintenanceRecords m ON r.RobotID = m.RobotID
GROUP BY r.ModelName;

CREATE VIEW SupplierPartContribution AS
SELECT s.SupplierName, COUNT(p.PartID) AS PartsSupplied
FROM Suppliers s
LEFT JOIN Parts p ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierName
ORDER BY PartsSupplied DESC;
------------------------
### joing
--------------------------------
SELECT 
    c.Name AS CustomerName,
    o.OrderID,
    o.OrderDate,
    r.ModelName,
    od.Quantity
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN OrderDetails od 
    ON o.OrderID = od.OrderID
JOIN Robots r
    ON od.RobotID = r.RobotID;
    
    #2
    SELECT 
    s.SupplierID,
    s.SupplierName,
    COUNT(p.PartID) AS TotalPartsSupplied
FROM Suppliers s
JOIN Parts p 
    ON s.SupplierID = p.SupplierID
GROUP BY s.SupplierID, s.SupplierName
HAVING COUNT(p.PartID) > 1;

#3

SELECT 
    c.CustomerID,
    c.Name AS CustomerName,
    SUM(od.Quantity * r.Cost) AS TotalSpending,
    CASE
        WHEN SUM(od.Quantity * r.Cost) >= 5000 THEN 'Platinum'
        WHEN SUM(od.Quantity * r.Cost) BETWEEN 2000 AND 4999 THEN 'Gold'
        ELSE 'Silver'
    END AS CustomerTier
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN OrderDetails od 
    ON o.OrderID = od.OrderID
JOIN Robots r 
    ON od.RobotID = r.RobotID
GROUP BY c.CustomerID, c.Name;

#4

SELECT 
    RobotID,
    ModelName,
    Cost
FROM Robots
WHERE Cost > (
    SELECT AVG(Cost)
    FROM Robots
);

#5

SELECT 
    c.CustomerID,
    c.Name AS CustomerName,
    SUM(od.Quantity * r.Cost) AS TotalSpending,
    RANK() OVER (ORDER BY SUM(od.Quantity * r.Cost) DESC) AS SpendingRank
FROM Customers c
JOIN Orders o 
    ON c.CustomerID = o.CustomerID
JOIN OrderDetails od 
    ON o.OrderID = od.OrderID
JOIN Robots r 
    ON od.RobotID = r.RobotID
GROUP BY c.CustomerID, c.Name;

-------------------------------------
#Tracking Queries 
----------------------------------------

EXPLAIN
SELECT c.Name, r.ModelName, SUM(od.Quantity) AS TotalOrdered
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Robots r ON od.RobotID = r.RobotID
GROUP BY c.Name, r.ModelName;




-- ==========================================================
-- STORED PROCEDURES
-- ==========================================================
DROP PROCEDURE IF EXISTS AddNewOrder;
DELIMITER $$
CREATE PROCEDURE AddNewOrder (
    IN pCustomerID INT,
    IN pRobotID INT,
    IN pQuantity INT
)
BEGIN
    DECLARE newOrderID INT;
    INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) 
    VALUES (pCustomerID, CURDATE(), 0);
    SET newOrderID = LAST_INSERT_ID();
    INSERT INTO OrderDetails (OrderID, RobotID, Quantity) 
    VALUES (newOrderID, pRobotID, pQuantity);
END$$
DELIMITER ;

CALL AddNewOrder(1, 2, 3);
SELECT * FROM Orders ORDER BY OrderID DESC LIMIT 1;
SELECT * FROM OrderDetails ORDER BY OrderDetailID DESC LIMIT 1;


DROP PROCEDURE IF EXISTS GetCustomerOrders;
DELIMITER $$

CREATE PROCEDURE GetCustomerOrders(IN pCustomerID INT)
BEGIN
    SELECT 
        o.OrderID, 
        o.OrderDate, 
        r.ModelName, 
        od.Quantity
    FROM Orders o
    JOIN OrderDetails od 
        ON o.OrderID = od.OrderID
    JOIN Robots r 
        ON od.RobotID = r.RobotID
    WHERE o.CustomerID = pCustomerID
    ORDER BY o.OrderDate DESC;
END$$

DELIMITER ;
CALL GetCustomerOrders(1);


DROP PROCEDURE IF EXISTS GetRobotMaintenance;
DELIMITER $$

CREATE PROCEDURE GetRobotMaintenance(IN pRobotID INT)
BEGIN
    SELECT 
        m.RecordID, 
        m.MaintenanceDate, 
        m.IssueDescription, 
        t.TechName
    FROM MaintenanceRecords m
    LEFT JOIN TechMaintenance tm 
        ON m.RecordID = tm.RecordID
    LEFT JOIN Technicians t 
        ON tm.TechnicianID = t.TechnicianID
    WHERE m.RobotID = pRobotID
    ORDER BY m.MaintenanceDate DESC;
END$$

DELIMITER ;
CALL GetRobotMaintenance(5);


DROP PROCEDURE IF EXISTS UpdateRobotStatus;
DELIMITER $$

CREATE PROCEDURE UpdateRobotStatus(
    IN pRobotID INT, 
    IN pNewStatus VARCHAR(20)
)
BEGIN
    IF pNewStatus IN ('Available', 'Sold', 'In Maintenance') THEN
        UPDATE Robots 
        SET Status = pNewStatus 
        WHERE RobotID = pRobotID;
    ELSE
        SIGNAL SQLSTATE '45000' 
            SET MESSAGE_TEXT = 'Invalid status. Allowed values: Available, Sold, In Maintenance.';
    END IF;
END$$

DELIMITER ;


-- ==========================================================
-- FUNCTIONS
-- ==========================================================
DELIMITER $$

CREATE FUNCTION GetRobotMaintenanceCount(pRobotID INT) RETURNS INT DETERMINISTIC
BEGIN
    DECLARE maintCount INT;
    SELECT COUNT(*) INTO maintCount FROM MaintenanceRecords WHERE RobotID = pRobotID;
    RETURN maintCount;
END$$

CREATE FUNCTION GetCustomerRevenue(pCustomerID INT) RETURNS DECIMAL(15,2) DETERMINISTIC
BEGIN
    DECLARE totalRevenue DECIMAL(15,2);
    SELECT IFNULL(SUM(od.Quantity * r.Cost), 0)
    INTO totalRevenue
    FROM Orders o
    JOIN OrderDetails od ON o.OrderID = od.OrderID
    JOIN Robots r ON od.RobotID = r.RobotID
    WHERE o.CustomerID = pCustomerID;
    RETURN totalRevenue;
END$$

DELIMITER 

CALL UpdateRobotStatus(5, 'Available');

SELECT GetCustomerRevenue(1) AS TotalRevenue;

-- ==========================================================
-- TRIGGERS
-- ==========================================================
DELIMITER $$

DROP TRIGGER IF EXISTS trg_after_insert_maintenance$$

CREATE TRIGGER trg_after_insert_maintenance
AFTER INSERT ON MaintenanceRecords
FOR EACH ROW
BEGIN
    UPDATE Robots 
    SET Status = 'In Maintenance' 
    WHERE RobotID = NEW.RobotID;
END$$

DELIMITER ;


CREATE TABLE RobotStatusLog (
    LogID INT AUTO_INCREMENT PRIMARY KEY,
    RobotID INT NOT NULL,
    OldStatus VARCHAR(20),
    NewStatus VARCHAR(20),
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (RobotID) REFERENCES Robots(RobotID)
);

DROP TRIGGER IF EXISTS trg_after_update_robot_status;
DELIMITER $$

CREATE TRIGGER trg_after_update_robot_status
AFTER UPDATE ON Robots
FOR EACH ROW
BEGIN
    -- Only log if the status actually changed
    IF OLD.Status <> NEW.Status THEN
        INSERT INTO RobotStatusLog (RobotID, OldStatus, NewStatus)
        VALUES (OLD.RobotID, OLD.Status, NEW.Status);
    END IF;
END$$

DELIMITER ;

-- Before updating
SELECT * FROM Robots WHERE RobotID = 5;

-- Update robot status
UPDATE Robots SET Status = 'Available' WHERE RobotID = 5;

-- Check log
SELECT * FROM RobotStatusLog WHERE RobotID = 5;


DROP TRIGGER IF EXISTS trg_before_insert_shipment;
DELIMITER $$

CREATE TRIGGER trg_before_insert_shipment
BEFORE INSERT ON Shipments
FOR EACH ROW
BEGIN
    DECLARE currentCount INT;

    -- Count how many shipments already in this warehouse
    SELECT COUNT(*) 
    INTO currentCount 
    FROM Shipments 
    WHERE WarehouseID = NEW.WarehouseID;

    -- Compare with capacity of that warehouse
    IF currentCount >= (
        SELECT Capacity 
        FROM Warehouses 
        WHERE WarehouseID = NEW.WarehouseID
    ) THEN
        SIGNAL SQLSTATE '45000' 
            SET MESSAGE_TEXT = 'Warehouse is at full capacity. Cannot add shipment.';
    END IF;
END$$

DELIMITER ;

-- Check warehouse capacity
SELECT * FROM Warehouses WHERE WarehouseID = 1;

-- Try inserting shipment
INSERT INTO Shipments (OrderID, WarehouseID, ShipDate) 
VALUES (1, 1, CURDATE());



DELIMITER $$
CREATE TRIGGER trg_after_insert_orderdetails
AFTER INSERT ON OrderDetails
FOR EACH ROW
BEGIN
    DECLARE robotCost DECIMAL(10,2);
    SELECT Cost INTO robotCost FROM Robots WHERE RobotID = NEW.RobotID;
    UPDATE Orders
    SET TotalAmount = TotalAmount + (robotCost * NEW.Quantity)
    WHERE OrderID = NEW.OrderID;
END$$

DELIMITER ;
INSERT INTO OrderDetails (OrderID, RobotID, Quantity)
VALUES (1, 2, 3);

SELECT OrderID, TotalAmount FROM Orders WHERE OrderID = 1;

