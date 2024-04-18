INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Main St', '123', 'Townsville', 'USA', NULL);
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Maple Ave', '456', 'Villageburg', 'Canada', NULL);
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Oak St', '789', 'Cityville', 'UK', NULL);
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Palm St', '321', 'Sunnytown', 'Australia', 'Apt 1');
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Cedar Rd', '654', 'Forestville', 'USA', NULL);
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Rue Montoyer', '75', 'Brussels', 'Belgium', '1000');
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Koningin Astridplein', '27', 'Antwerp', 'Belgium', '2018');
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Rue Aldringen', '5-7', 'Luxembourg', 'Luxembourg', '1118');
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Bulevardul Unirii', '54', 'Bucharest', 'Romania', '030833');
INSERT INTO locations (STREET, HOUSENO, CITY, COUNTRY, BOXNR)
VALUES('Jl. Mampang Prapatan', '15', 'Jakarta', 'Indonesia', '12790');

INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
    ('Apples: Buy 2 or more, Get 20% off', 20, 2);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
    ('25% off on purchase of 3 or more Milk cartons', 25, 3);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
    ('Buy 2 or more Yogurts, Get 10% off', 10, 2);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
    ('Spend €20 or more on Organic Products, Get 10% off', 10, 1);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
    ('Weekend Special: Buy 5 Bananas, Get 1 Free', 100, 6);

INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (0.35, 'Chiquita Bananas', 1, 'Fresh and ripe bananas', 'Chiquita', 'B', 'kg');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (0.08, 'Jonagold Apple', 150, 'Very sweet and juicy apple with a slight hint of sourness', 'BelOrta', 'B', 'g');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (0.33, '365 Essential skim milk', 1, 'Fresh skim milk. Needs to be stored in the freezer', 'Delhaize De Leeuw', 'A', 'liter');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (1.82, 'Salmon Fillet with skin', 260, 'Fresh salmon fillet', 'Delhaize De Leeuw', 'A', 'g');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, measurementUnit) VALUES
    (1.35, 'Skyr Yogurt', 450, 'Creamy yogurt', 'Arla Skyr', 'g');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (0.88, 'Broccoli', 1, 'The greenest of green veggies', 'Delhaize De Leeuw', 'A', 'pc');
INSERT INTO products (name, productionPrice, measurementUnit, quantity, nutriScore, MANUFACTURER, DESCRIPTION)
VALUES  ('pink lady Apple', 1.99, 'kg', 2, 'A', 'Pink Lady', 'Slightly sour crunchy apples'); /*price 3.00*/
INSERT INTO products (name, productionPrice, measurementUnit, quantity, nutriScore, MANUFACTURER, DESCRIPTION)
VALUES  ('Fyffes Banana', 0.49, 'pc', 10, 'B', 'Fyffes organic productions', 'firm and ripe bananas');/*4.90*/
INSERT INTO products (name, productionPrice, measurementUnit, quantity, nutriScore, MANUFACTURER, DESCRIPTION)
VALUES  ('Actimel Milk', 1.29, 'liter', 3, 'C', 'Actimel', 'refreshing and thick milk'); /*3.87*/
INSERT INTO products (name, productionPrice, measurementUnit, quantity, nutriScore, MANUFACTURER)
VALUES  ('Tiger Bread', 2.49, 'loaf', 1, 'D', 'Delhaize De Leeuw'); /*2.49*/
INSERT INTO products (name, productionPrice, measurementUnit, quantity, nutriScore, MANUFACTURER, DESCRIPTION)
VALUES  ('Chicken Breast', 5.99, 'kg', 0.5, 'C', 'Delhaize De Leeuw', 'tender and juicy chicken breast'); /*2.99*/

INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(100, 3, 'Y');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(75, 4, 'N');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(30, 2, 'Y');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(20, 2, 'Y');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(50, 3, 'N');

INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'brussels' AND lower(a.STREET) = 'rue montoyer'), 'SHOP & GO DELHAIZE EU PARLIAMENT', '+32494328274', null);
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'antwerp' AND lower(a.STREET) = 'koningin astridplein'), 'SHOP & GO DELHAIZE CENTRAAL STATION', '+3232338200', 'https://www.facebook.com/Shop-Go-Centraal-Station-Antwerpen-204241786709820/');
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'luxembourg' AND lower(a.STREET) = 'rue aldringen'), 'PROXY INT DELHAIZE HAMILIUS', '+352262724', 'https://www.facebook.com/Delhaize.lu');
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'bucharest' AND lower(a.STREET) = 'bulevardul unirii'), 'Mega Image Unirii', '+4031623456', null);
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'jakarta' AND lower(a.STREET) = 'jl. mampang prapatan'), 'Super Indo Mampang', '+62217946253', null);


-- Inserting realistic records into Offers table
-- Adding new offers based on the adjusted promos
-- Adjusting quantity and price to reflect the new promo requirements
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SHOP & GO DELHAIZE EU PARLIAMENT'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'jonagold apple'), TO_DATE('2024-03-19', 'YYYY-MM-DD') , (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Apples: Buy 2 or more, Get 20% off'), 6, 1.98, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SHOP & GO DELHAIZE CENTRAAL STATION'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = '365 essential skim milk'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = '25% off on purchase of 3 or more Milk cartons'), 3, 1.86, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'PROXY INT DELHAIZE HAMILIUS'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'salmon fillet with skin'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Spend €20 or more on Organic Products, Get 10% off'), 2, 4.24, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'MEGA IMAGE UNIRII'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'skyr yogurt'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Buy 2 or more Yogurts, Get 10% off'), 2, 2.98, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SUPER INDO MAMPANG'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'chiquita bananas'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SUPER INDO MAMPANG'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'actimel milk'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SUPER INDO MAMPANG'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'fyffes banana'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SUPER INDO MAMPANG'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'pink lady apple'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SUPER INDO MAMPANG'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'chicken breast'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);

INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('john@example.com', 100, 'Password1', 'Mr', 'John', 'Doe', '123456789', TO_DATE('1990-05-15', 'YYYY-MM-DD'), 'Y', 'Y', (SELECT locationId FROM locations WHERE STREET = 'Main St'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('jane@example.com', 150, 'Password2', 'Mrs', 'Jane', 'Smith', '987654321', TO_DATE('1985-10-20', 'YYYY-MM-DD'), 'Y', 'Y', (SELECT locationId FROM locations WHERE STREET= 'Maple Ave'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('bob@example.com', 75, 'Password3', 'Dr', 'Bob', 'Johnson', NULL, TO_DATE('1975-08-10', 'YYYY-MM-DD'), 'N', 'Y', (SELECT locationId FROM locations WHERE STREET = 'Oak St'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('alice@example.com', 200, 'Password4', 'Mrs', 'Alice', 'Williams', '555111222', TO_DATE('1982-03-25', 'YYYY-MM-DD'), 'Y', 'Y', (SELECT locationId FROM locations WHERE STREET = 'Palm St'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('sam@example.com', 50, 'Password5', 'Mr', 'Sam', 'Brown', '333444555', TO_DATE('1995-12-03', 'YYYY-MM-DD'), 'Y', 'N', (SELECT locationId FROM locations WHERE STREET = 'Cedar Rd'));

INSERT INTO transactions (CUSTOMERID, transactionDate)
VALUES((SELECT CUSTOMERS.CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com'), TO_DATE('2024-03-01', 'YYYY-MM-DD'));
INSERT INTO transactions (CUSTOMERID, transactionDate)
VALUES((SELECT CUSTOMERS.CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com'), TO_DATE('2024-03-02', 'YYYY-MM-DD'));
INSERT INTO transactions (CUSTOMERID, transactionDate)
VALUES((SELECT CUSTOMERS.CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com'), TO_DATE('2024-03-03', 'YYYY-MM-DD'));
INSERT INTO transactions (CUSTOMERID, transactionDate)
VALUES((SELECT CUSTOMERS.CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'alice@example.com'), TO_DATE('2024-03-04', 'YYYY-MM-DD'));
INSERT INTO transactions (CUSTOMERID, transactionDate)
VALUES((SELECT CUSTOMERS.CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'sam@example.com'), TO_DATE('2024-03-05', 'YYYY-MM-DD'));

-- John's transactions
INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-01', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE lower(NAME) = 'jonagold apple'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE lower(NAME) = 'jonagold apple') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE lower(NAME) = 'jonagold apple') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT discountId FROM discounts WHERE discountPercentage = 100 AND DISCOUNTSTARTSFROMQUANTITY = 3),
           'No warranty available',
           TO_DATE('2024-04-25', 'YYYY-MM-DD')
       );

INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-01', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'Fyffes Banana'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Fyffes Banana') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Fyffes Banana') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT discountId FROM discounts WHERE discountPercentage = 75 AND DISCOUNTSTARTSFROMQUANTITY = 4),
           '5 days full warranty',
           TO_DATE('2024-04-23', 'YYYY-MM-DD')
       );

INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-01', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'pink lady Apple'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'pink lady Apple') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'pink lady Apple') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           '7 days full warranty',
           TO_DATE('2024-04-19', 'YYYY-MM-DD')
       );

-- Jane's transactions
INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-02', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'pink lady Apple'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'pink lady Apple') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'pink lady Apple') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           '7 days full warranty',
           TO_DATE('2024-04-21', 'YYYY-MM-DD')
       );

INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-02', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'Actimel Milk'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Actimel Milk') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Actimel Milk') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           'No warranty available',
           TO_DATE('2024-05-03', 'YYYY-MM-DD')
       );

INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-02', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'Actimel Milk'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Actimel Milk') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Actimel Milk') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           'No-fault warranty protection for accidental damage',
           TO_DATE('2024-04-23', 'YYYY-MM-DD')
       );

-- Bob's transactions
INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-03', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'Chicken Breast'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Chicken Breast') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Chicken Breast') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           'No warranty available',
           TO_DATE('2024-04-24', 'YYYY-MM-DD')
       );

INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-03', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'Chicken Breast'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Chicken Breast') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Chicken Breast') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           'Warranty extends to original purchaser only',
           TO_DATE('2024-04-25', 'YYYY-MM-DD')
       );

INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-03', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE NAME = 'Chicken Breast'),
           (SELECT shopId FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Chicken Breast') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           (SELECT startDate FROM Offers WHERE productId = (SELECT productId FROM products WHERE NAME = 'Chicken Breast') AND startDate = (TO_DATE('2024-03-19', 'YYYY-MM-DD'))),
           NULL,
           'Warranty extends to original purchaser only',
           TO_DATE('2024-04-28', 'YYYY-MM-DD')
       );
