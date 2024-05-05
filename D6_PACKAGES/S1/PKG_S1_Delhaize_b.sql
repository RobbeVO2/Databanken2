CREATE OR REPLACE PACKAGE BODY PKG_S1_DELHAIZE AS
    PROCEDURE empty_tables_S1 IS
    BEGIN
        -- Disable Constraints
        EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS DISABLE CONSTRAINT LOCATIONS_SHOPS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT SHOPS_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT PRODUCTS_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT PROMO_OFFERS_FK';

        -- Truncate
        EXECUTE IMMEDIATE 'TRUNCATE TABLE LOCATIONS';
        EXECUTE IMMEDIATE 'TRUNCATE TABLE DELHAIZESHOPS';
        EXECUTE IMMEDIATE 'TRUNCATE TABLE OFFERS';
        EXECUTE IMMEDIATE 'TRUNCATE TABLE PRODUCTS';
        EXECUTE IMMEDIATE 'TRUNCATE TABLE PROMOS';

        -- Remove watermark
        EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS MODIFY (SHOPID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
        EXECUTE IMMEDIATE 'ALTER TABLE LOCATIONS MODIFY (LOCATIONID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
        EXECUTE IMMEDIATE 'ALTER TABLE PRODUCTS MODIFY (PRODUCTID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
        EXECUTE IMMEDIATE 'ALTER TABLE PROMOS MODIFY (PROMOID GENERATED ALWAYS AS IDENTITY (START WITH 1))';

        -- Enable constraints
        EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS ENABLE CONSTRAINT LOCATIONS_SHOPS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT SHOPS_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT PRODUCTS_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT PROMO_OFFERS_FK';

        DBMS_OUTPUT.PUT_LINE('Emptied all S1 tables');
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error occurred: ' || SQLERRM);
            ROLLBACK;
    END empty_tables_S1;

    PROCEDURE add_new_delhaizeshop(p_locationId DELHAIZESHOPS.LOCATIONID%TYPE, p_name DELHAIZESHOPS.NAME%TYPE,
     p_phoneNumber DELHAIZESHOPS.PHONENUMBER%TYPE, p_facebook DELHAIZESHOPS.FACEBOOK%TYPE) IS
    BEGIN
        INSERT INTO DelhaizeShops (locationId, name, phoneNumber, facebook) VALUES
            (p_locationId, p_name, p_phoneNumber, p_facebook);
    END add_new_delhaizeshop;

    PROCEDURE add_new_offer(p_shopId OFFERS.SHOPID%TYPE, p_productId OFFERS.PRODUCTID%TYPE,
     p_startDate OFFERS.STARTDATE%TYPE, p_promoId OFFERS.PROMOID%TYPE, p_quantity OFFERS.QUANTITY%TYPE,
      p_price OFFERS.PRICE%TYPE, p_endDate OFFERS.ENDDATE%TYPE) IS
    BEGIN
        INSERT INTO Offers (shopId, productId, startDate, promoId, quantity, price, endDate) VALUES
            (p_shopId, p_productId, p_startDate, p_promoId, p_quantity, p_price, p_endDate);
    END add_new_offer;

    PROCEDURE add_new_product(p_production_price PRODUCTS.PRODUCTIONPRICE%TYPE, p_name PRODUCTS.NAME%TYPE,
     p_quantity PRODUCTS.QUANTITY%TYPE, p_description PRODUCTS.DESCRIPTION%TYPE, p_manufacturer PRODUCTS.MANUFACTURER%TYPE,
      p_nutri_score PRODUCTS.NUTRISCORE%TYPE, p_measurement_unit PRODUCTS.MEASUREMENTUNIT%TYPE) IS
    BEGIN
        INSERT INTO PRODUCTS(productionprice, name, quantity, description, manufacturer, nutriscore, measurementunit) VALUES
            (p_production_price, p_name, p_quantity, p_description, p_manufacturer, p_nutri_score, p_measurement_unit);
    END add_new_product;

    PROCEDURE add_new_promo(p_condition PROMOS.CONDITION%TYPE, p_percentage PROMOS.PERCENTAGE%TYPE, p_starting_quantity PROMOS.STARTINGQUANTITY%TYPE) IS
    BEGIN
        INSERT INTO PROMOS(condition, percentage, startingquantity)  VALUES
            (p_condition, p_percentage, p_starting_quantity);
    END add_new_promo;

    PROCEDURE add_new_location(p_street LOCATIONS.STREET%TYPE, p_houseNo LOCATIONS.HOUSENO%TYPE, p_city LOCATIONS.CITY%TYPE, p_country LOCATIONS.COUNTRY%TYPE, p_boxNr LOCATIONS.BOXNR%TYPE) IS
    BEGIN
        INSERT INTO LOCATIONS(street, houseno, city, country, boxnr) VALUES
            (p_street, p_houseNo, p_city, p_country, p_boxNr);
    END add_new_location;

    FUNCTION lookup_delhaizeshop(p_name PRODUCTS.NAME%TYPE) RETURN DELHAIZESHOPS.SHOPID%TYPE IS
        s_id DELHAIZESHOPS.SHOPID%TYPE;
    BEGIN
         SELECT SHOPID
         INTO s_id
         FROM DELHAIZESHOPS
         WHERE lower(NAME) = lower(p_name);
         RETURN s_id;
    END lookup_delhaizeshop;

    FUNCTION lookup_product(p_name PRODUCTS.NAME%TYPE) RETURN PRODUCTS.PRODUCTID%TYPE IS
        p_id PRODUCTS.PRODUCTID%TYPE;
    BEGIN
         SELECT PRODUCTID
         INTO p_id
         FROM PRODUCTS
         WHERE lower(NAME) = lower(p_name);
         RETURN p_id;
    END lookup_product;

    FUNCTION lookup_promo(p_condition PROMOS.CONDITION%TYPE) RETURN PROMOS.PROMOID%TYPE IS
        pr_id PROMOS.PROMOID%TYPE;
    BEGIN
        SELECT PROMOID
        INTO pr_id
        FROM PROMOS
        WHERE lower(CONDITION) = lower(p_condition);
        RETURN pr_id;
    END lookup_promo;

    FUNCTION lookup_location(p_country LOCATIONS.COUNTRY%TYPE, p_city LOCATIONS.CITY%TYPE, p_street LOCATIONS.STREET%TYPE, p_houseNo LOCATIONS.HOUSENO%TYPE) RETURN LOCATIONS.LOCATIONID%TYPE IS
        l_id LOCATIONS.LOCATIONID%TYPE;
    BEGIN
        SELECT LOCATIONID
        INTO l_id
        FROM LOCATIONS
        WHERE lower(COUNTRY) = lower(p_country)
          AND lower(CITY) = lower(p_city)
          AND lower(STREET) = lower(p_street)
          AND lower(HOUSENO) = lower(p_houseNo);
        RETURN l_id;
    END lookup_location;

    /*FUNCTION give_random_delhaizeshop RETURN VARCHAR2 IS
    BEGIN
        SELECT NAME FROM DELHAIZESHOPS WHERE SHOPID = FLOOR(DBMS_RANDOM.VALUE * ((SELECT MAX(SHOPID) FROM DELHAIZESHOPS) - (SELECT MIN(SHOPID) FROM DELHAIZESHOPS) + 1)) + (SELECT MIN(SHOPID) FROM DELHAIZESHOPS);
    END give_random_delhaizeshop;*/

    PROCEDURE fill_tables_S1 IS
    BEGIN
        add_new_location('Main St', '123', 'Townsville', 'USA', NULL);
        add_new_location('Maple Ave', '456', 'Villageburg', 'Canada', NULL);
        add_new_location('Oak St', '789', 'Cityville', 'UK', NULL);
        add_new_location('Palm St', '321', 'Sunnytown', 'Australia', 'Apt 1');
        add_new_location('Cedar Rd', '654', 'Forestville', 'USA', NULL);
        add_new_location('Rue Montoyer', '75', 'Brussels', 'Belgium', '1000');
        add_new_location('Koningin Astridplein', '27', 'Antwerp', 'Belgium', '2018');
        add_new_location('Rue Aldringen', '5-7', 'Luxembourg', 'Luxembourg', '1118');
        add_new_location('Bulevardul Unirii', '54', 'Bucharest', 'Romania', '030833');
        add_new_location('Jl. Mampang Prapatan', '15', 'Jakarta', 'Indonesia', '12790');
        add_new_promo('Apples: Buy 2 or more, Get 20% off', 20, 2);
        add_new_promo('25% off on purchase of 3 or more Milk cartons', 25, 3);
        add_new_promo('Buy 2 or more Yogurts, Get 10% off', 10, 2);
        add_new_promo('Spend €20 or more on Organic Products, Get 10% off', 10, 1);
        add_new_promo('Weekend Special: Buy 5 Bananas, Get 1 Free', 100, 6);
        add_new_product(0.35, 'Chiquita Bananas', 1, 'Fresh and ripe bananas', 'Chiquita', 'B', 'kg');
        add_new_product(0.08, 'Jonagold Apple', 150, 'Very sweet and juicy apple with a slight hint of sourness', 'BelOrta', 'B', 'g');
        add_new_product(0.33, '365 Essential skim milk', 1, 'Fresh skim milk. Needs to be stored in the freezer', 'Delhaize De Leeuw', 'A', 'liter');
        add_new_product(1.82, 'Salmon Fillet with skin', 260, 'Fresh salmon fillet', 'Delhaize De Leeuw', 'A', 'g');
        add_new_product(1.35, 'Skyr Yogurt', 450, 'Creamy yogurt', 'Arla Skyr', null, 'g');
        add_new_product(0.88, 'Broccoli', 1, 'The greenest of green veggies', 'Delhaize De Leeuw', 'A', 'pc');
        add_new_product(1.99, 'pink lady Apple', 2, 'Slightly sour crunchy apples', 'Pink Lady', 'A', 'kg');
        add_new_product(0.49, 'Fyffes Banana', 10, 'firm and ripe bananas', 'Fyffes organic productions', 'B', 'pc');
        add_new_product(1.29, 'Actimel Milk', 3, 'refreshing and thick milk', 'Actimel', 'C', 'liter');
        add_new_product(2.49, 'Tiger Bread', 1, null, 'Delhaize De Leeuw', 'D', 'loaf');
        add_new_product(5.99, 'Chicken Breast', 0.5, 'tender and juicy chicken breast', 'Delhaize De Leeuw', 'C', 'kg');
        add_new_delhaizeshop(LOOKUP_LOCATION('belgium', 'brussels', 'rue montoyer', '75'), 'SHOP & GO DELHAIZE EU PARLIAMENT', '+32494328274', null);
        add_new_delhaizeshop(LOOKUP_LOCATION('luxembourg', 'luxembourg', 'Rue Aldringen', '5-7'), 'SHOP & GO DELHAIZE CENTRAAL STATION', '+3232338200', 'https://www.facebook.com/Shop-Go-Centraal-Station-Antwerpen-204241786709820/');
        add_new_delhaizeshop(LOOKUP_LOCATION('belgium', 'antwerp', 'koningin astridplein', '27'), 'PROXY INT DELHAIZE HAMILIUS', '+352262724', 'https://www.facebook.com/Delhaize.lu');
        add_new_delhaizeshop(LOOKUP_LOCATION('romania', 'bucharest', 'bulevardul unirii', '54'), 'Mega Image Unirii', '+4031623456', null);
        add_new_delhaizeshop(LOOKUP_LOCATION('indonesia', 'jakarta', 'Jl. Mampang Prapatan', '15'), 'Super Indo Mampang', '+62217946253', null);
        add_new_offer(lookup_delhaizeshop('SHOP & GO DELHAIZE EU PARLIAMENT'), lookup_product('jonagold apple'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), lookup_promo('Apples: Buy 2 or more, Get 20% off'), 6, 1.98, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('SHOP & GO DELHAIZE CENTRAAL STATION'), lookup_product('365 essential skim milk'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), lookup_promo('25% off on purchase of 3 or more Milk cartons'), 3, 1.86, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('PROXY INT DELHAIZE HAMILIUS'), lookup_product('salmon fillet with skin'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), lookup_promo('Spend €20 or more on Organic Products, Get 10% off'), 2, 4.24, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('MEGA IMAGE UNIRII'), lookup_product('skyr yogurt'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), lookup_promo('Buy 2 or more Yogurts, Get 10% off'), 2, 2.98, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('SUPER INDO MAMPANG'), lookup_product('chiquita bananas'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), lookup_promo('Weekend Special: Buy 5 Bananas, Get 1 Free'), 1, 2.49, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('SUPER INDO MAMPANG'), lookup_product('actimel milk'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), null, 1, 2.49, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('SUPER INDO MAMPANG'), lookup_product('fyffes banana'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), null, 1, 2.49, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('SUPER INDO MAMPANG'), lookup_product('pink lady apple'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), null, 1, 2.49, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
        add_new_offer(lookup_delhaizeshop('SUPER INDO MAMPANG'), lookup_product('chicken breast'), TO_DATE('2024-03-19', 'YYYY-MM-DD'), null, 1, 2.49, TO_DATE('2024-03-19', 'YYYY-MM-DD') + 14);
    END fill_tables_S1;

    PROCEDURE TESTFILL
        IS
    BEGIN
        add_new_location('Main St', '123', 'Townsville', 'USA', NULL);
        add_new_location('Maple Ave', '456', 'Villageburg', 'Canada', NULL);
        add_new_location('Oak St', '789', 'Cityville', 'UK', NULL);
        add_new_location('Palm St', '321', 'Sunnytown', 'Australia', 'Apt 1');
        add_new_location('Cedar Rd', '654', 'Forestville', 'USA', NULL);
        add_new_location('Rue Montoyer', '75', 'Brussels', 'Belgium', '1000');
        add_new_location('Koningin Astridplein', '27', 'Antwerp', 'Belgium', '2018');
        add_new_location('Rue Aldringen', '5-7', 'Luxembourg', 'Luxembourg', '1118');
        add_new_location('Bulevardul Unirii', '54', 'Bucharest', 'Romania', '030833');
        add_new_location('Jl. Mampang Prapatan', '15', 'Jakarta', 'Indonesia', '12790');
        add_new_delhaizeshop(LOOKUP_LOCATION('Luxembourg', 'Luxembourg', 'Rue Aldringen', '5-7'), 'SHOP & GO DELHAIZE CENTRAAL STATION', '+3232338200', 'https://www.facebook.com/Shop-Go-Centraal-Station-Antwerpen-204241786709820/');
    END TESTFILL;
    PROCEDURE bewijs_M4_S1
        IS
    BEGIN
        EMPTY_TABLES_S1();
        FILL_TABLES_S1();
    END;
END PKG_S1_DELHAIZE;

BEGIN
    PKG_S1_DELHAIZE.BEWIJS_M4_S1();
END;

BEGIN
    PKG_S1_DELHAIZE.EMPTY_TABLES_S1();
end;

SELECT * FROM LOCATIONS

BEGIN
    PKG_S1_DELHAIZE.TESTFILL();
end;

ALTER PACKAGE PKG_S2_DELHAIZE COMPILE BODY;

