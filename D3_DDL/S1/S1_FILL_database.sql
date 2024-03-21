INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    (1, 'SHOP & GO DELHAIZE EU PARLIAMENT', '+32494328274', null);
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    (2, 'SHOP & GO DELHAIZE CENTRAAL STATION', '+3232338200', 'https://www.facebook.com/Shop-Go-Centraal-Station-Antwerpen-204241786709820/');
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    (3, 'PROXY INT DELHAIZE HAMILIUS', '+352262724', 'https://www.facebook.com/Delhaize.lu');
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    (4, 'Mega Image Unirii', '+4031623456', null);
INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    (5, 'Super Indo Mampang', '+62217946253', null);


INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
('Cheese Products: Buy 2 or more, Get 20% off', 20, 2);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
('25% off on purchase of 3 or more Milk cartons', 25, 3);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
('Buy 2 or more Yogurts, Get 10% off', 10, 2);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
('Spend €20 or more on Organic Products, Get €5 off', 20, 1);
INSERT INTO Promos (condition, percentage, startingQuantity) VALUES
('Weekend Special: Buy 5 Bananas, Get 1 Free', 100, 6);

-- Inserting realistic records into Products table
-- Assuming we have more products for the new promos
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
(0.35, 'Chiquita Bananas', 1, 'Fresh and ripe bananas', 'Chiquita', 'B', 'kg');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
(0.08, 'Jonagold Apple', 150, 'Very sweet and juicy apple with a slight hint of sourness', 'BelOrta', 'B', 'g');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
(0.33, '365 Essential skim milk', 1, 'Fresh skim milk. Needs to be stored in the freezer', 'Delhaize De Leeuw', 'A', 'liter');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
(1.82, 'Salmon Fillet with skin', 260, 'Fresh salmon fillet', 'Delhaize De Leeuw', 'A', 'g');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
(1.35, 'Skyr Yogurt', 450, 'Creamy yogurt', 'Arla Skyr', null, 'g');
INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
(0.88, 'Broccoli', 1, 'The greenest of green veggies', 'Delhaize De Leeuw', 'A', 'pc');

-- Inserting realistic records into Offers table
-- Adding new offers based on the adjusted promos
-- Adjusting quantity and price to reflect the new promo requirements
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
(1, 2, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual), 1, 1, 1.98, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
(2, 3, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual), 2, 3, 1.86, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
(3, 4, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual), 3, 2, 4.24, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
(4, 5, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual), 4, 2, 2.98, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual) + 14);
INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
(5, 1, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual), 5, 1, 2.49, (SELECT TO_DATE('2024-03-19 12:00:00', 'YYYY-MM-DD HH24:MI:SS') FROM dual) + 14);