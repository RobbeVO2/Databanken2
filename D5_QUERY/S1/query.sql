/* S1 @query 1: Shop (A) - Location - Offer (D) */
SELECT ds.NAME shop, l.*, o.PRODUCTID, o.PRICE
FROM LOCATIONS l
         JOIN DELHAIZESHOPS ds ON l.LOCATIONID = ds.LOCATIONID
         JOIN OFFERS o ON o.SHOPID=ds.SHOPID
ORDER BY l.LOCATIONID;

/* S1 @query 2: Shop (A) - Offer (D) - Promo (C) - Product (B) */
SELECT CASE WHEN ds.SHOPID IS NULL THEN NULL ELSE 'shop ' || ds.SHOPID || ': ' || ds.NAME END AS shop,
       CASE WHEN o.PRODUCTID IS NULL OR o.SHOPID IS NULL THEN NULL
            ELSE 'product ' || o.PRODUCTID || ' in shop ' || o.SHOPID || ' for ' || o.PRICE END as offer,
       CASE WHEN pr.PROMOID IS NULL THEN NULL ELSE 'promo ' || pr.PROMOID || ': ' || pr.CONDITION END AS promo,
       'product ' || pd.PRODUCTID || ': ' || pd.NAME AS product
FROM OFFERS o
JOIN PRODUCTS pd on pd.PRODUCTID = o.PRODUCTID
JOIN DELHAIZESHOPS ds on o.SHOPID = ds.SHOPID
JOIN PROMOS pr on o.PROMOID = pr.PROMOID;


