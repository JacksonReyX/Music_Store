-- Customers
INSERT INTO Customer (CustFN, CustLN)
VALUES  ('Aidan', 'Scott'),
        ('Jackson', 'Reynolds'),
        ('Corey', 'Thiry'),
        ('Harrison', 'Schmidtt');

-- Employees
INSERT INTO Employee (CommissionRate, PayRate, EmpFN, EmpLN)
VALUES  (20, 18.00, 'Chris', 'Barnes'),
        (18, 15.00, 'James', 'Park'),
        (15, 13.50, 'Fred', 'Brown');

-- More Employees
INSERT INTO Employee (CommissionRate, PayRate, EmpFN, EmpLN) VALUES
(10, 18.50, 'Jason', 'Ward'),
(15, 18.50, 'Kevin', 'Walsh'),
(12, 21.00, 'Catherine', 'Leach'),
(10, 21.00, 'Sierra', 'Horton'),
(11, 15.00, 'Emma', 'Caplan'),
(11, 15.00, 'Ally', 'Russell');


-- Accessories
INSERT INTO Accessory (Name, Price)
VALUES  ('Guitar Strap', 14.99),
        ('Guitar Pick', 0.25),
        ('Guitar Strings', 4.99),
        ('Instrument Cable', 12.99),
        ('Snare Drum Stand', 34.99),
        ('Cymbal Stand', 29.99),
        ('Drum Throne', 74.99),
        ('Rosin', 3.49),
        ('Instrument Reed', 4.99);

-- M:N between accessories and customers
INSERT INTO BuysAccess(AccessID, CustomerID)
VALUES  (1, 1),
        (2, 1),
        (3, 1),
        (4, 1),
        (5, 2),
        (6, 2),
        (7, 2),
        (8, 4),
        (9, 3);

-- M:N between accessories and customers
INSERT INTO SellsAccess(AccessID, EmployeeID)
VALUES  (1, 3),
        (2, 3),
        (3, 3),
        (4, 3),
        (5, 2),
        (6, 2),
        (7, 2),
        (8, 3),
        (9, 1);

-- Instruments
-- Listed out instrument by instrument instead of by table

-- Percussion Inst Misc
INSERT INTO Instrument (SerialNum, Name, Price, DateReceived, InstCondition, Brand, Used, Electric)
VALUES (983247, 'Bongos', 49.99, '2022-04-01', 'Good', 'Meinl', 1, 0);
INSERT INTO PercussionInst (SerialNum, Size)
VALUES (983247, '20 cm');

-- Snare Drums

-- Kick Drums

-- Toms

-- Cymbals

-- Band Instruments

-- Guitars
INSERT INTO Instrument (SerialNum, Name, Price, DateReceived, InstCondition, Brand, Used, Electric, CustomerID, EmployeeID)
VALUES (5012305, 'TOD10N', 699.99, '2023-06-24', 'Mint', 'Ibanez', 0, 1, 1, 3);
INSERT INTO StringInst (SerialNum, WoodType, Size)
VALUES (5012305, 'Sitkah Sprice', 'Full');
INSERT INTO Guitar (SerialNum, NumStrings, BridgeType, BodyShape, Scale, NeckConstruction)
VALUES (5012305, 6, 'Classical', 'T-Style', 25.5, 'Neck-through');
INSERT INTO Pickup (Pickup, SerialNum)
VALUES ('Piezo', 5012305);

INSERT INTO Instrument (SerialNum, Name, Price, DateReceived, InstCondition, Brand, Used, Electric, CustomerID, EmployeeID)
VALUES (2058345, 'SC Custom II FR', 369.99, '2021-03-21', 'Mint', 'Harley Benton', 0, 1, 1, 3);
INSERT INTO StringInst (SerialNum, WoodType, Size)
VALUES (2058345, 'Meranti', 'Full');
INSERT INTO Guitar (SerialNum, NumStrings, BridgeType, BodyShape, Scale, NeckConstruction)
VALUES (2058345, 6, 'Floyd Rose', 'Single-Cut', 25.5, 'Neck-through');
INSERT INTO Pickup (Pickup, SerialNum)
VALUES ('Humbucker Neck', 2058345);
INSERT INTO Pickup (Pickup, SerialNum)
VALUES ('Humbucker Bridge', 2058345);

-- Orchestra Instruments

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
