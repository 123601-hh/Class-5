-- 1. Create the Client object type
CREATE OR REPLACE TYPE Client_Type AS OBJECT (
    id_client NUMBER,
    name VARCHAR2(50),
    phone VARCHAR2(15)
);
/

-- 2. Create the Clients object table
CREATE TABLE Clients OF Client_Type;

-- 3. Add primary key constraint
ALTER TABLE Clients ADD CONSTRAINT pk_client PRIMARY KEY (id_client);

-- 4. Insert at least three clients
INSERT INTO Clients VALUES (Client_Type(101, 'Alice Smith', '555-0101'));
INSERT INTO Clients VALUES (Client_Type(102, 'Andrew Jones', '555-0102'));
INSERT INTO Clients VALUES (Client_Type(103, 'Bob Brown', '555-0103'));

-- 5. Query clients whose name starts with "A"
SELECT * FROM Clients c WHERE c.name LIKE 'A%';
