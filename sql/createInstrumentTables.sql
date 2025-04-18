CREATE TABLE Customer(
CustomerID	INT			AUTO_INCREMENT,
CustFN	    VARCHAR(20)	NOT NULL,
CustLN	    VARCHAR(30)	NOT NULL,
PRIMARY KEY(CustomerID)
);

CREATE TABLE Employee(
EmployeeID		INT			    AUTO_INCREMENT,
CommissionRate	INT,
PayRate		    DOUBLE(10,2)	NOT NULL,
EmpFN			VARCHAR(20)	    NOT NULL,
EmpLN			VARCHAR(30)	    NOT NULL,
PRIMARY KEY(EmployeeID)
);

CREATE TABLE Accessory(
AccessID	INT			    AUTO_INCREMENT,
Name		VARCHAR(30)	    NOT NULL,
Price       DOUBLE(10, 2)   NOT NULL,
PRIMARY KEY(AccessID)
);

CREATE TABLE BuysAccess(
AccessID	INT,
CustomerID	INT,
PRIMARY KEY(AccessID, CustomerID),
FOREIGN KEY(AccessID) REFERENCES Accessory(AccessID),
FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID)
);

CREATE TABLE SellsAccess(
AccessID	INT,
EmployeeID	INT,
PRIMARY KEY(AccessID, EmployeeID),
FOREIGN KEY(AccessID) REFERENCES Accessory(AccessID),
FOREIGN KEY(EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE Instrument(
SerialNum		INT,
Name			VARCHAR(30)	    NOT NULL,
Price			DOUBLE(10,2)	NOT NULL,
DateReceived	DATE			NOT NULL,
InstCondition	VARCHAR(20)	    NOT NULL,
Brand			VARCHAR(30),
Used			TINYINT(1)		NOT NULL,
Electric		TINYINT(1)		NOT NULL,
CustomerID		INT,
EmployeeID		INT,
PRIMARY KEY(SerialNum),
FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID),
FOREIGN KEY(EmployeeID) REFERENCES Employee(EmployeeID)
);

CREATE TABLE InstrumentFor(
SerialNum	INT,
AccessID	INT,
PRIMARY KEY(SerialNum, AccessID),
FOREIGN KEY(SerialNum) REFERENCES Instrument(SerialNum),
FOREIGN KEY(AccessID) REFERENCES Accessory(AccessID)
);

CREATE TABLE PercussionInst(
SerialNum	INT,
Size		VARCHAR(20) NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES Instrument(SerialNum)
);

CREATE TABLE Snare(
SerialNum	INT,
Type		VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES PercussionInst(SerialNum)
);

CREATE TABLE SnareMetal(
SnareMetal	VARCHAR(20),
SerialNum	INT,
PRIMARY KEY(SnareMetal, SerialNum),
FOREIGN KEY(SerialNum) REFERENCES Snare(SerialNum)
);

CREATE TABLE Kick(
SerialNum	INT,
WoodType	VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES PercussionInst(SerialNum)
);

CREATE TABLE Tom(
SerialNum	INT,
Type		VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES PercussionInst(SerialNum)
);

CREATE TABLE Cymbal(
SerialNum	INT,
MetalType	VARCHAR(20)	NOT NULL,
Type		VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES PercussionInst(SerialNum)
);

CREATE TABLE BandInst(
SerialNum	INT,
Type		VARCHAR(20)	NOT NULL,
Size		VARCHAR(20)	NOT NULL,
NoteRange	VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES Instrument(SerialNum)
);

CREATE TABLE StringInst(
SerialNum	INT,
WoodType	VARCHAR(20)	NOT NULL,
Size		VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES Instrument(SerialNum)
);

CREATE TABLE OrchestraInst(
SerialNum	INT,
Type		VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES StringInst(SerialNum)
);

CREATE TABLE Guitar(
SerialNum		INT,
NumStrings		INT			    NOT NULL,
BridgeType		VARCHAR(20)	    NOT NULL,
BodyShape		VARCHAR(20)	    NOT NULL,
Scale			DOUBLE(10,2)	NOT NULL,
NeckConstruction	VARCHAR(20)	NOT NULL,
PRIMARY KEY(SerialNum),
FOREIGN KEY(SerialNum) REFERENCES StringInst(SerialNum)
);

CREATE TABLE Pickup(
Pickup	    VARCHAR(30),
SerialNum	INT,
PRIMARY KEY(Pickup, SerialNum),
FOREIGN KEY(SerialNum) REFERENCES Guitar(SerialNum)
);