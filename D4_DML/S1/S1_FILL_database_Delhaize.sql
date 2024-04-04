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

INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SHOP & GO DELHAIZE EU PARLIAMENT'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'jonagold apple'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Apples: Buy 2 or more, Get 20% off'), 6, 1.98, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SHOP & GO DELHAIZE CENTRAAL STATION'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = '365 essential skim milk'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = '25% off on purchase of 3 or more Milk cartons'), 3, 1.86, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'PROXY INT DELHAIZE HAMILIUS'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'salmon fillet with skin'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Spend €20 or more on Organic Products, Get 10% off'), 2, 4.24, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'MEGA IMAGE UNIRII'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'skyr yogurt'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Buy 2 or more Yogurts, Get 10% off'), 2, 2.98, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SUPER INDO MAMPANG'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'chiquita bananas'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual), (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14);