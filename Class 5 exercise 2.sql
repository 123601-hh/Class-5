-- 1. Create ElectronicProduct as a subtype of Product
CREATE OR REPLACE TYPE ElectronicProduct_Type UNDER Product_Type (
    warranty NUMBER -- warranty period in months
);
/

-- 2. Insert an electronic product using the subtype constructor
INSERT INTO Products VALUES (ElectronicProduct_Type(4, 'Smartphone', 599.00, 24));

-- 3. Query all products with their information
SELECT * FROM Products;