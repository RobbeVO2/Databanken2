INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (0.35, 'Chiquita Bananas', 1, 'Fresh and ripe bananas', 'Chiquita', 'F', 'kg');

INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'brussels'
        AND lower(a.STREET) = 'rue montoyer'), 'SHOP & GO DELHAIZE EU PARLIAMENT', '+32494328274',
        'www.google.com/be');

INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SHOP & GO DELHAIZE EU PARLIAMENT'),
     (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'jonagold apple'),
     (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14,
     (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Apples: Buy 2 or more, Get 20% off'), 6,
     1.98, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual));