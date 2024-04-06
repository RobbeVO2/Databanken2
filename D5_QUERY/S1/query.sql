SELECT 'S1-A  : Delhaize_shops' AS table_name, (SELECT COUNT(*) FROM DELHAIZESHOPS) AS table_count FROM DUAL UNION
SELECT 'S1-B  : Products'                    , (SELECT COUNT(*) FROM PRODUCTS)                     FROM DUAL UNION
SELECT 'S1-C  : Promos'                      , (SELECT COUNT(*) FROM PROMOS)                       FROM DUAL UNION
SELECT 'S1-D  : Offers'                      , (SELECT COUNT(*) FROM OFFERS)                       FROM DUAL UNION
SELECT 'S2-W  : Discounts'                   , (SELECT COUNT(*) FROM DISCOUNTS)                    FROM DUAL UNION
SELECT 'S2-X  : Customers'                   , (SELECT COUNT(*) FROM CUSTOMERS)                    FROM DUAL UNION
SELECT 'S2-Y  : Transactions'                , (SELECT COUNT(*) FROM TRANSACTIONS)                 FROM DUAL UNION
SELECT 'S2-Z  : Items'                       , (SELECT COUNT(*) FROM ITEMS)                        FROM DUAL UNION
SELECT 'S1_   : Locations'                   , (SELECT COUNT(*) FROM LOCATIONS)                    FROM DUAL;


/*  */
SELECT CASE WHEN ds.SHOPID IS NULL THEN NULL ELSE 'shop ' || ds.SHOPID || ': ' || ds.NAME END AS shop,
       CASE WHEN o.PRODUCTID IS NULL OR o.SHOPID IS NULL THEN NULL
            ELSE 'product ' || o.PRODUCTID || ' in shop ' || o.SHOPID || ' for ' || o.PRICE END as offer,
       CASE WHEN pr.PROMOID IS NULL THEN NULL ELSE 'promo ' || pr.PROMOID || ': ' || pr.CONDITION END AS promo,
       'product ' || pd.PRODUCTID || ': ' || pd.NAME AS product
FROM OFFERS o
JOIN PRODUCTS pd on pd.PRODUCTID = o.PRODUCTID
JOIN DELHAIZESHOPS ds on o.SHOPID = ds.SHOPID
JOIN PROMOS pr on o.PROMOID = pr.PROMOID;

SELECT ds.NAME shop, l.*, o.PRODUCTID, o.PRICE
FROM LOCATIONS l
JOIN DELHAIZESHOPS ds ON l.LOCATIONID = ds.LOCATIONID
<<<<<<< HEAD
JOIN OFFERS o ON o.SHOPID=ds.SHOPID
=======
>>>>>>> e64fe155175a8b88b7ff0606f27e0fcfdf136f66
ORDER BY l.LOCATIONID;

INSERT INTO Products (productionPrice, name, quantity, description, manufacturer, nutriScore, measurementUnit) VALUES
    (0.35, 'Chiquita Bananas', 1, 'Fresh and ripe bananas', 'Chiquita', 'F', 'kg');

INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
    ((SELECT a.LOCATIONID from LOCATIONS a WHERE lower(a.CITY) = 'brussels' AND lower(a.STREET) = 'rue montoyer'), 'SHOP & GO DELHAIZE EU PARLIAMENT', '+32494328274', 'www.google.com/be');

INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
    ((SELECT d.SHOPID from DELHAIZESHOPS d WHERE upper(d.NAME) = 'SHOP & GO DELHAIZE EU PARLIAMENT'), (SELECT pd.PRODUCTID FROM PRODUCTS pd WHERE lower(pd.NAME) = 'jonagold apple'), (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual) + 14, (SELECT PROMOID from PROMOS pm WHERE pm.CONDITION = 'Apples: Buy 2 or more, Get 20% off'), 6, 1.98, (SELECT TO_DATE('2024-03-19', 'YYYY-MM-DD') FROM dual));

DROP VIEW Top3ExpensiveOffers CASCADE CONSTRAINTS;

CREATE VIEW Top3ExpensiveOffers AS
SELECT o.price, ds.name AS shop_name, p.name AS product_name, pr.percentage, pr.STARTINGQUANTITY FROM PROJECT.OFFERS o
JOIN PROJECT.DELHAIZESHOPS ds on ds.SHOPID = o.SHOPID
JOIN PROJECT.PRODUCTS p on o.PRODUCTID = p.PRODUCTID
JOIN PROJECT.PROMOS pr on pr.PROMOID = o.PROMOID
ORDER BY o.PRICE DESC
FETCH FIRST 3 ROWS ONLY;

GRANT SELECT ON Top3ExpensiveOffers TO PUBLIC;

SELECT * FROM Top3ExpensiveOffers


/*kleine aanpassing voor push*/
