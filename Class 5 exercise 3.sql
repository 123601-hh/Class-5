-- 1. Get ID and Name of all products
SELECT p.id_product, p.name FROM Products p;

-- 2. Get Name and Price of products with price > 50
SELECT p.name, p.price FROM Products p WHERE p.price > 50;

-- 3. Get Name and Warranty for electronic products only
-- We use TREAT to access the 'warranty' attribute of the subtype
SELECT p.name, TREAT(VALUE(p) AS ElectronicProduct_Type).warranty AS warranty_months
FROM Products p
WHERE VALUE(p) IS OF (ElectronicProduct_Type);