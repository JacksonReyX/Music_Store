-- Two-Table Join
SELECT
    c.CustFN AS FirstName,
    c.CustLN AS LastName,
    a.Name AS AccessoryName,
    a.Price
FROM 
    BuysAccess ba
JOIN 
    Customer c ON ba.CustomerID = c.CustomerID
JOIN 
    Accessory a ON ba.AccessID = a.AccessID;


-- Three-Table Join
SELECT 
    e.EmpFN AS EmployeeFirst,
    e.EmpLN AS EmployeeLast,
    a.Name AS AccessoryName,
    c.CustFN AS CustomerFirst,
    c.CustLN AS CustomerLast
FROM 
    SellsAccess sa
JOIN 
    Employee e ON sa.EmployeeID = e.EmployeeID
JOIN 
    Accessory a ON sa.AccessID = a.AccessID
JOIN 
    BuysAccess ba ON a.AccessID = ba.AccessID
JOIN 
    Customer c ON ba.CustomerID = c.CustomerID;



-- Self-Join
SELECT 
    e1.EmpFN AS Employee1, 
    e2.EmpFN AS Employee2, 
    e1.PayRate
FROM 
    Employee e1
JOIN 
    Employee e2 ON e1.PayRate = e2.PayRate AND e1.EmployeeID != e2.EmployeeID;


-- Aggregate Function
SELECT AVG(Price) AS AveragePrice
FROM Accessory;


-- GROUP BY + HAVING
SELECT 
    Price, 
    COUNT(*) AS AccessoryCount
FROM 
    Accessory
GROUP BY 
    Price
HAVING 
    COUNT(*) > 1;


--LIKE Wildcard Search
SELECT *
FROM Accessory
WHERE Name LIKE '%Guitar%';


-- Subquery
SELECT *
FROM Accessory
WHERE Price > (SELECT AVG(Price) FROM Accessory);


-- Stored Function
DELIMITER //
CREATE FUNCTION getFullName(cid INT)
RETURNS VARCHAR(100)
DETERMINISTIC
BEGIN
    DECLARE fullName VARCHAR(100);
    SELECT CONCAT(CustFN, ' ', CustLN)
    INTO fullName
    FROM Customer
    WHERE CustomerID = cid;
    RETURN fullName;
END //
DELIMITER ;

SELECT getFullName(CustomerID) as CustomerName
FROM Customer;


-- Stored Procedure
DELIMITER //
CREATE PROCEDURE getAccessoriesByEmployee(IN empID INT)
BEGIN
    SELECT a.Name
    FROM SellsAccess sa
    JOIN Accessory a ON sa.AccessID = a.AccessID
    WHERE sa.EmployeeID = empID;
END //
DELIMITER ;

CALL getAccessoriesByEmployee(2);

-- Trigger
CREATE TABLE LogTable (
    logID INT AUTO_INCREMENT PRIMARY KEY,
    action VARCHAR(255),
    logTime TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //
CREATE TRIGGER after_accessory_insert
AFTER INSERT ON Accessory
FOR EACH ROW
BEGIN
    INSERT INTO LogTable(action)
    VALUES (CONCAT('Added accessory: ', NEW.Name));
END //
DELIMITER ;
