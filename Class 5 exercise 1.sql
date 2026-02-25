-- 1. Create the base object type for Products
CREATE OR REPLACE TYPE Product_Type AS OBJECT (
    id_product NUMBER,
    name VARCHAR2(50),
    price NUMBER(6,2)
) NOT FINAL; -- Required for inheritance in Exercise 2
/

-- 2. Create the object table based on the type
CREATE TABLE Products OF Product_Type (
    CONSTRAINT pk_product PRIMARY KEY (id_product)
);
/

-- 3. Insert three products into the table
INSERT INTO Products VALUES (Product_Type(1, 'Keyboard', 45.50));
INSERT INTO Products VALUES (Product_Type(2, 'Mouse', 25.00));
INSERT INTO Products VALUES (Product_Type(3, 'Monitor', 150.99));