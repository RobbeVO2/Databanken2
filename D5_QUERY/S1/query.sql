SELECT 'S1-A  : Delhaize_shops' AS table_name, (SELECT COUNT(*) FROM DELHAIZESHOPS) AS table_count FROM DUAL UNION
SELECT 'S1-B  : Products'                    , (SELECT COUNT(*) FROM PRODUCTS)                     FROM DUAL UNION
SELECT 'S1-C  : Promos'                      , (SELECT COUNT(*) FROM PROMOS)                       FROM DUAL UNION
SELECT 'S1-D  : Offers'                      , (SELECT COUNT(*) FROM OFFERS)                       FROM DUAL UNION
SELECT 'S2-W  : Discounts'                   , (SELECT COUNT(*) FROM DISCOUNTS)                    FROM DUAL UNION
SELECT 'S2-X  : Customers'                   , (SELECT COUNT(*) FROM CUSTOMERS)                    FROM DUAL UNION
SELECT 'S2-Y  : Transactions'                , (SELECT COUNT(*) FROM TRANSACTIONS)                 FROM DUAL UNION
SELECT 'S2-Z  : Items'                       , (SELECT COUNT(*) FROM ITEMS)                        FROM DUAL UNION
SELECT 'S1_   : Locations'                   , (SELECT COUNT(*) FROM LOCATIONS)                    FROM DUAL;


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
JOIN OFFERS o ON o.SHOPID=ds.SHOPID
ORDER BY l.LOCATIONID;


DROP VIEW Top3ExpensiveOffers CASCADE CONSTRAINTS;

CREATE VIEW PROJECT.Top3ExpensiveOffers AS
SELECT o.price, ds.name AS shop_name, p.name AS product_name, pr.percentage, pr.STARTINGQUANTITY FROM PROJECT.OFFERS o
JOIN PROJECT.DELHAIZESHOPS ds on ds.SHOPID = o.SHOPID
JOIN PROJECT.PRODUCTS p on o.PRODUCTID = p.PRODUCTID
JOIN PROJECT.PROMOS pr on pr.PROMOID = o.PROMOID
ORDER BY o.PRICE DESC
FETCH FIRST 3 ROWS ONLY;

DROP PUBLIC SYNONYM S1_VIEW_SYNONYM

CREATE PUBLIC SYNONYM S1_VIEW_SYNONYM FOR PROJECT.Top3ExpensiveOffers;

GRANT SELECT ON S1_VIEW_SYNONYM TO PUBLIC;

