-- This view will return a row for each pickup. This is correct, but it can be made easier to read on the front-end site
CREATE VIEW GuitarDetails AS
SELECT SerialNum, Name, Price, Brand, DateReceived, BodyShape, Size, Scale, NeckConstruction, BridgeType, NumStrings, WoodType, InstCondition, Used, Electric, Pickup, CustomerID, EmployeeID
FROM Guitar
NATURAL JOIN StringInst
NATURAL JOIN Instrument
NATURAL JOIN Pickup;