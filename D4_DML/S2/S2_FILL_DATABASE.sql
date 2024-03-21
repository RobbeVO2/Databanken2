-- Example data for products
INSERT INTO products (productName, price, unit, quantity, amount, nutriScore)
VALUES  ('Apple', 1.99, 'kg', 2, 3.98, 'A');
INSERT INTO products (productName, price, unit, quantity, amount, nutriScore)
VALUES  ('Banana', 0.49, 'each', 10, 4.90, 'B');
INSERT INTO products (productName, price, unit, quantity, amount, nutriScore)
VALUES  ('Milk', 1.29, 'liter', 3, 3.87, 'C');
INSERT INTO products (productName, price, unit, quantity, amount, nutriScore)
VALUES  ('Bread', 2.49, 'loaf', 1, 2.49, 'D');
INSERT INTO products (productName, price, unit, quantity, amount, nutriScore)
VALUES  ('Chicken Breast', 5.99, 'kg', 0.5, 2.995, 'C');

-- Example data for locations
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

-- Example data for discounts
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(100, 3, 'Y');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(75, 4, 'N');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(30, 2, 'Y');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(20, 2, 'Y');
INSERT INTO discounts (discountPercentage, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE) VALUES(50, 3, 'N');

-- Example data for klanten
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('john@example.com', 100, 'password1', 'Mr', 'John', 'Doe', '123456789', TO_DATE('1990-05-15', 'YYYY-MM-DD'), 'Y', 'Y', (SELECT locationId FROM locations WHERE STREET = 'Main St'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('jane@example.com', 150, 'password2', 'Mrs', 'Jane', 'Smith', '987654321', TO_DATE('1985-10-20', 'YYYY-MM-DD'), 'Y', 'Y', (SELECT locationId FROM locations WHERE STREET= 'Maple Ave'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('bob@example.com', 75, 'password3', 'Dr', 'Bob', 'Johnson', NULL, TO_DATE('1975-08-10', 'YYYY-MM-DD'), 'N', 'Y', (SELECT locationId FROM locations WHERE STREET = 'Oak St'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('alice@example.com', 200, 'password4', 'Mrs', 'Alice', 'Williams', '555111222', TO_DATE('1982-03-25', 'YYYY-MM-DD'), 'Y', 'Y', (SELECT locationId FROM locations WHERE STREET = 'Palm St'));
INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
VALUES('sam@example.com', 50, 'password5', 'Mr', 'Sam', 'Brown', '333444555', TO_DATE('1995-12-03', 'YYYY-MM-DD'), 'Y', 'N', (SELECT locationId FROM locations WHERE STREET = 'Cedar Rd'));

-- Example data for transactions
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

-- Example data for items
INSERT INTO items (transactionId, productId, discountId)
VALUES (
        (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-01', 'YYYY-MM-DD'))),
        (SELECT productId FROM products WHERE productName = 'Apple'),
        (SELECT discountId FROM discounts WHERE discountPercentage = 100 AND DISCOUNTSTARTSFROMQUANTITY = 3)
);

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-01', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Banana'),
           (SELECT discountId FROM discounts WHERE discountPercentage = 75 AND DISCOUNTSTARTSFROMQUANTITY = 4)
       );

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'john@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-01', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Apple'),
           NULL
       );

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-02', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Apple'),
           NULL
       );

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-02', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Milk'),
           NULL
       );

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'jane@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-02', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Milk'),
           NULL
       );

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-03', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Chicken Breast'),
           NULL
       );


INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-03', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Chicken Breast'),
           NULL
       );

INSERT INTO items (transactionId, productId, discountId)
VALUES (
           (SELECT transactionId FROM transactions WHERE CUSTOMERID = (SELECT CUSTOMERID FROM CUSTOMERS WHERE EMAIL = 'bob@example.com' AND TRANSACTIONDATE = TO_DATE('2024-03-03', 'YYYY-MM-DD'))),
           (SELECT productId FROM products WHERE productName = 'Chicken Breast'),
           NULL
       );


SELECT * FROM DISCOUNTS;