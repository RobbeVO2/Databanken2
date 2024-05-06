BEGIN
    PKG_S2_DELHAIZE.EMPTY_TABLES();
    PKG_S1_DELHAIZE.EMPTY_TABLES_S1();
END;

ALTER PACKAGE PKG_S1_DELHAIZE COMPILE BODY;
ALTER PACKAGE PKG_S2_DELHAIZE COMPILE BODY;

BEGIN
    PKG_S1_DELHAIZE.BEWIJS_M4_S1();
end;

ALTER PACKAGE PKG_S1_DELHAIZE COMPILE BODY;
ALTER PACKAGE PKG_S2_DELHAIZE COMPILE BODY;

BEGIN
    PKG_S2_DELHAIZE.bewijs_M4_S2();
    COMMIT;
END;

SELECT 'S1-A  : Delhaize_shops' AS table_name, (SELECT COUNT(*) FROM DELHAIZESHOPS) AS table_count FROM DUAL UNION
SELECT 'S1-B  : Products'                    , (SELECT COUNT(*) FROM PRODUCTS)                     FROM DUAL UNION
SELECT 'S1-C  : Promos'                      , (SELECT COUNT(*) FROM PROMOS)                       FROM DUAL UNION
SELECT 'S1-D  : Offers'                      , (SELECT COUNT(*) FROM OFFERS)                       FROM DUAL UNION
SELECT 'S2-W  : Discounts'                   , (SELECT COUNT(*) FROM DISCOUNTS)                    FROM DUAL UNION
SELECT 'S2-X  : Customers'                   , (SELECT COUNT(*) FROM CUSTOMERS)                    FROM DUAL UNION
SELECT 'S2-Y  : Transactions'                , (SELECT COUNT(*) FROM TRANSACTIONS)                 FROM DUAL UNION
SELECT 'S2-Z  : Items'                       , (SELECT COUNT(*) FROM ITEMS)                        FROM DUAL UNION
SELECT 'S1_   : Locations'                   , (SELECT COUNT(*) FROM LOCATIONS)         FROM DUAL;