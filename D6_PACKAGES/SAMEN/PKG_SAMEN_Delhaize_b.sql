CREATE OR REPLACE PACKAGE BODY PKG_SAMEN_DELHAIZE AS

    -- =============================
    -- == Constants ==
    -- =============================

    c_store_prefix T_STRING_LIST := T_STRING_LIST('DELHAIZE SHOP & GO', 'DELHAIZE PROXY INT', 'DELHAIZE MAXI', 'DELHAIZE FRESH MARKET', 'DELHAIZE CITY', 'DELHAIZE DISCOUNT', 'DELHAIZE EXPRESS', 'DELHAIZE HYPER', 'DELHAIZE SUPERMARKET', 'DELHAIZE GOURMET');
    c_store_suffix T_STRING_LIST := T_STRING_LIST('City', 'Town', 'Village', 'Plaza', 'Square', 'Market', 'Junction', 'Mall', 'Corner', 'Center', 'Park');


    c_street_names T_STRING_LIST := T_STRING_LIST(
            'Maple Avenue',     'Main Street',          'Oak Street',       'Cedar Lane',       'Elm Street',       'Pine Street',      'Sunset Boulevard',
            'Park Avenue',      'Washington Street',    'Broadway',         'Highland Avenue',  'Spring Street',    'River Road',       'Lakeview Drive',
            'Forest Lane',      'Greenwood Avenue',     'Church Street',    'Ridge Road',       'Valley Drive',     'Crescent Avenue',  'Hillcrest Drive',
            'Grove Street',     'Willow Lane',          'Meadow Lane',      'Brookside Drive',  'Sycamore Street',  'Winding Way',      'Fairview Avenue',
            'Hickory Lane',     'Juniper Road'
        );

    c_town_names T_STRING_LIST := T_STRING_LIST(
            'Springfield',      'Windsor',      'Bristol',      'Fairview',         'Greenville',       'Meadowbrook',      'Oakwood',      'Riverside',        'Chestnut Hill',
            'Pinecrest',        'Brookside',    'Hillcrest',    'Maplewood',        'Cedarville',       'Willow Creek',     'Lakeview',     'Sunset Valley',    'Hickory Hills',
            'Highland Park',    'Greenwood',    'Sunnydale',    'Ridgecrest',       'Valley Forge',     'Winston',          'Fairfield',    'Millbrook',        'Glenwood',
            'Northfield',       'Weston',       'Evergreen'
        );

    c_countries T_STRING_LIST := T_STRING_LIST(
            'United States',    'Canada',   'Australia',    'United Kingdom',   'Germany',  'France',       'Italy',        'Spain',    'Japan',        'China',
            'Brazil',           'India',    'Russia',       'South Africa',     'Mexico',   'Argentina',    'South Korea',  'Turkey',   'Indonesia',    'Nigeria',
            'Saudi Arabia',     'Egypt',    'Pakistan',     'Iran',             'Vietnam',  'Philippines',  'Bangladesh',   'Thailand', 'Colombia',     'Ukraine'
        );

    -- =============================
    -- == Timestamp ==
    -- =============================

    g_timestamp TIMESTAMP := CURRENT_TIMESTAMP;

    FUNCTION timestamp_diff(a timestamp, b timestamp)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT (day    from (a-b))*24*60*60 +
               EXTRACT (hour   from (a-b))*60*60+
               EXTRACT (minute from (a-b))*60+
               EXTRACT (second from (a-b));
    END;

    PROCEDURE log_timestamp(p_text IN VARCHAR2) IS
        v_dt NUMBER;
    BEGIN
        v_dt := timestamp_diff(CURRENT_TIMESTAMP, g_timestamp);
        g_timestamp := CURRENT_TIMESTAMP;
        DBMS_OUTPUT.PUT_LINE('[Timestamp] ' || RPAD(p_text, 40) || TO_CHAR(1000 * v_dt, '9999990.0') || ' ms');
    END;


    -- =============================
    -- == Randomizer Helpers ==
    -- =============================

    FUNCTION random_integer( p_min IN PLS_INTEGER, p_max IN PLS_INTEGER)
    RETURN PLS_INTEGER IS
    BEGIN
        RETURN p_min + DBMS_RANDOM.VALUE * (p_max - p_min);
    END;

    FUNCTION random_capital_letter(p_last_letter CHAR DEFAULT 'Z')
    RETURN CHAR IS
    BEGIN
        return CHR(random_integer(65,ASCII(p_last_letter)));
    END;

    FUNCTION random_bool(p_percentage_true IN PLS_INTEGER)
    RETURN BOOLEAN IS
    BEGIN
        return random_integer(1,100) < p_percentage_true;
    END;

    FUNCTION random_bool_char(p_percentage_true IN PLS_INTEGER)
    RETURN CHAR IS
    BEGIN
        IF random_bool(p_percentage_true) THEN return 'Y';
        END IF;
        return 'N';
    END;

    FUNCTION random_double(p_min IN NUMBER, p_max IN NUMBER)
    RETURN NUMBER IS
    BEGIN
        return p_min + DBMS_RANDOM.VALUE * (p_max - p_min);
    END;

    FUNCTION random_string_from_list(p_string_list IN t_string_list)
    RETURN VARCHAR2 IS
        v_random_index PLS_INTEGER;
    BEGIN
        v_random_index := random_integer(1, p_string_list.COUNT);
        RETURN p_string_list(v_random_index);
    END;

    FUNCTION random_int_from_list(p_int_list IN T_INT_LIST)
    RETURN PLS_INTEGER IS
        v_random_index PLS_INTEGER;
    BEGIN
        v_random_index := random_integer(1, p_int_list.COUNT);
        return p_int_list(v_random_index);
    end;

    FUNCTION random_date( p_start_date IN DATE, p_period_in_days IN PLS_INTEGER)
    RETURN DATE IS
        v_random_days PLS_INTEGER;
    BEGIN
        v_random_days := random_integer(1, p_period_in_days);
        RETURN p_start_date + v_random_days;
    END;

    FUNCTION random_date_between_years(startYear IN PLS_INTEGER, endYear IN PLS_INTEGER)
        RETURN DATE IS
        v_start_date DATE := TO_DATE(startYear || '-01-01', 'YYYY-MM-DD');
        v_days_in_range PLS_INTEGER := 365 * (endYear - startYear);
    BEGIN
        return random_date(v_start_date, v_days_in_range);
    END;



    -- =============================
    -- == Specific Randomizer Helpers ==
    -- =============================


    FUNCTION random_warranty
    RETURN VARCHAR2 IS
        v_warranty_days PLS_INTEGER;
        v_type_options T_STRING_LIST := T_STRING_LIST('Limited ', 'Comprehensive ', 'Extended ', 'Basic ', 'Full ');
        v_description_options T_STRING_LIST := T_STRING_LIST('Warranty ', 'Guarantee ', 'Coverage ', 'Service Plan ', 'Protection Plan ');
        v_status_options T_STRING_LIST := T_STRING_LIST('Included', 'Available', 'Not included', 'Optional', 'Expired');
        v_type VARCHAR2(30) := random_string_from_list(v_type_options);
        v_description VARCHAR2(30) := random_string_from_list(v_description_options);
        v_status VARCHAR2(30) := random_string_from_list(v_status_options);
    BEGIN
        v_warranty_days := random_integer(3, 180);
        return (v_warranty_days || '-day ' || v_type || v_description || v_status);
    end;

    FUNCTION random_phone_number RETURN VARCHAR2 IS
    BEGIN
        RETURN '+324'
                   || TO_CHAR(random_integer(50, 99), '00')
                   || TO_CHAR(random_integer(0, 99), '00')
                   || TO_CHAR(random_integer(0, 99), '00');
    END random_phone_number;

    FUNCTION random_facebook_link(p_name IN VARCHAR2) RETURN VARCHAR2 IS
        v_facebook_link VARCHAR2(80);
    BEGIN
        v_facebook_link := 'https://www.facebook.com/delhaize' || p_name || '-' || random_integer(1, 99999);
        RETURN v_facebook_link;
    END random_facebook_link;

    FUNCTION random_delhaize_name(p_town_name IN VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        return random_string_from_list(c_store_prefix) || ' ' || p_town_name || ' ' || random_string_from_list(c_store_suffix);
    END;

        --PROCEDURE random_locations_batch(p_batch_size IN PLS_INTEGER, p_location_list IN OUT T_LOCATION_LIST, )




    -- =============================
    -- == Single Random Rows ==
    -- =============================

    FUNCTION random_product
    RETURN t_product_rec IS
        v_product T_PRODUCT_REC;
    BEGIN
        v_product.NAME :='Product ' || random_integer(0, 1000000000);
        v_product.DESCRIPTION := 'Lorem ipsum';
        v_product.MANUFACTURER := 'Boma vleesindustrie NV';
        v_product.MEASUREMENTUNIT := 'pounds';
        v_product.NUTRISCORE := 'C';
        v_product.PRODUCTIONPRICE := 4;
        v_product.QUANTITY := 1;
        return v_product;
    END;

    FUNCTION random_promo
    RETURN T_PROMO_REC IS
        v_promo T_PROMO_REC;
    BEGIN
        v_promo.CONDITION := 'Lorem Ipsum';
        v_promo.PERCENTAGE := random_integer(1, 15) * 5;
        v_promo.STARTINGQUANTITY := random_integer(2, 6);
        return v_promo;
    END;

    FUNCTION random_offer(p_shop_id_list IN T_INT_LIST, p_product_id_list IN T_INT_LIST, p_promo_id_list T_INT_LIST)
    RETURN T_OFFER_REC IS
        v_offer T_OFFER_REC;
        v_date DATE;
    BEGIN
        v_date := RANDOM_DATE_BETWEEN_YEARS(2000, 2020);
        v_offer.PRODUCTID := random_int_from_list(p_product_id_list);
        v_offer.SHOPID := random_int_from_list(p_shop_id_list);
        v_offer.STARTDATE := v_date;
        v_offer.PROMOID := random_int_from_list(p_promo_id_list);
        v_offer.QUANTITY := 2;
        v_offer.ENDDATE := random_date(v_date, 200);
        v_offer.PRICE := random_double(1, 10);
        return  v_offer;
    END;

    FUNCTION random_shop(p_location IN T_LOCATION_BASIC_INFO)
    RETURN T_SHOP_REC IS
        v_shop T_SHOP_REC;
    BEGIN
        v_shop.LOCATIONID := p_location.LOCATIONID;
        v_shop.PHONENUMBER := random_phone_number();
        v_shop.NAME := random_delhaize_name(p_location.CITY);
        v_shop.FACEBOOK := random_facebook_link(p_location.CITY);
        return v_shop;
    END;

    FUNCTION random_discount
    RETURN t_discount_rec IS
        v_discount t_discount_rec;
    BEGIN
        v_discount.DISCOUNTISREPEATABLE := random_bool_char(50);
        v_discount.DISCOUNTSTARTSFROMQUANTITY := random_integer(2, 5);
        v_discount.DISCOUNTPERCENTAGE := 5 * random_integer(2, 20);
        return v_discount;
    end;

    FUNCTION random_location
    RETURN T_LOCATION_REC IS
        v_location T_LOCATION_REC;
        v_has_boxnr BOOLEAN;
    BEGIN
        v_location.STREET := random_string_from_list(c_street_names);
        v_location.CITY := random_string_from_list(c_town_names);
        v_location.COUNTRY := random_string_from_list(c_countries);
        v_location.HOUSENO := random_integer(1, 100);
        v_has_boxnr := random_bool(30);
        IF v_has_boxnr THEN
            v_location.BOXNR := TO_CHAR(random_integer(0,5), 'FM0') || TO_CHAR(random_integer(1,20), 'FM000') || random_capital_letter('J');
        end if;
        return v_location;
    END;

    -- =============================
    -- == Single Batch Functions ==
    -- =============================

    PROCEDURE add_product_batch(p_amount IN PLS_INTEGER, v_product_PAB IN OUT T_PRODUCT_LIST)
    IS
    BEGIN
        FOR i IN 1..p_amount LOOP
            v_product_PAB(i) := random_product();
        END LOOP;

        FORALL i IN 1..p_amount
            INSERT INTO PRODUCTS(PRODUCTIONPRICE, NAME, QUANTITY, DESCRIPTION, MANUFACTURER, NUTRISCORE, MEASUREMENTUNIT)
            VALUES(
                   v_product_PAB(i).PRODUCTIONPRICE,
                   v_product_PAB(i).NAME,
                   v_product_PAB(i).QUANTITY,
                   v_product_PAB(i).DESCRIPTION,
                   v_product_PAB(i).MANUFACTURER,
                   v_product_PAB(i).NUTRISCORE,
                   v_product_PAB(i).MEASUREMENTUNIT);
    END;

    PROCEDURE add_promo_batch(p_amount IN PLS_INTEGER, PAB IN OUT T_PROMO_LIST)
        IS
    BEGIN
        FOR i IN 1..p_amount LOOP  PAB(i) := random_promo(); END LOOP;
        FORALL i IN 1..p_amount
            INSERT INTO PROMOS(CONDITION, PERCENTAGE, STARTINGQUANTITY) VALUES (PAB(i).CONDITION, PAB(i).PERCENTAGE, PAB(i).STARTINGQUANTITY);
    END;

    PROCEDURE add_offer_batch(p_amount IN PLS_INTEGER, p_shop_ids IN T_INT_LIST, p_product_ids IN T_INT_LIST, p_promo_ids IN T_INT_LIST, PAB IN OUT T_OFFER_LIST)
        IS
    BEGIN
        FOR i IN 1..p_amount LOOP
            PAB(i) := random_offer(p_shop_ids, p_product_ids, p_promo_ids);
        END LOOP;
        log_timestamp('Generating offers');

        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT SHOPS_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT PROMO_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT PRODUCTS_OFFERS_FK';

        FORALL i IN 1..p_amount
            INSERT INTO OFFERS(SHOPID, PRODUCTID, STARTDATE, PROMOID, QUANTITY, PRICE, ENDDATE)
            VALUES (PAB(i).SHOPID, PAB(i).PRODUCTID, PAB(i).STARTDATE, PAB(i).PROMOID, PAB(i).QUANTITY, PAB(i).PRICE, PAB(i).ENDDATE);

        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT SHOPS_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT PROMO_OFFERS_FK';
        EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT PRODUCTS_OFFERS_FK';

        log_timestamp('Inserting Offers');
    END;

    PROCEDURE add_discount_batch(p_amount IN PLS_INTEGER, v_discount_pre_allocated_buffer IN OUT t_discount_list)
    IS
    BEGIN
        FOR i IN 1..p_amount LOOP
            v_discount_pre_allocated_buffer(i) := random_discount();
        END LOOP;

        FORALL i IN 1..p_amount
            INSERT INTO DISCOUNTS(DISCOUNTPERCENTAGE, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE)
            VALUES (v_discount_pre_allocated_buffer(i).DISCOUNTPERCENTAGE, v_discount_pre_allocated_buffer(i).DISCOUNTSTARTSFROMQUANTITY, v_discount_pre_allocated_buffer(i).DISCOUNTISREPEATABLE)
            --RETURNING DISCOUNTID BULK COLLECT INTO v_discount_id_buffer
        ;
    end;

    PROCEDURE add_location_batch(
        p_amount IN PLS_INTEGER,
        p_location_pre_allocated_buffer IN OUT T_LOCATION_LIST,
        p_id_buffer IN OUT T_LOCATION_BASIC_LIST
        )
    IS
    BEGIN

        FOR i IN 1..p_amount LOOP
            p_location_pre_allocated_buffer(i) := random_location();
        END LOOP;
        log_timestamp('Generating locations');

        FORALL i IN 1..p_amount
            INSERT INTO LOCATIONS(STREET, HOUSENO, CITY, COUNTRY, BOXNR)
            VALUES (
                    p_location_pre_allocated_buffer(i).STREET,
                    p_location_pre_allocated_buffer(i).HOUSENO,
                    p_location_pre_allocated_buffer(i).CITY,
                    p_location_pre_allocated_buffer(i).COUNTRY,
                    p_location_pre_allocated_buffer(i).BOXNR
                   )
                RETURNING LOCATIONID,CITY BULK COLLECT INTO p_id_buffer;
        log_timestamp('Inserting locations');
    END;


    PROCEDURE add_shop_batch_with_locations(
        p_amount IN PLS_INTEGER,
        p_shop_pre_allocated_buffer IN OUT T_SHOP_LIST,
        p_location_pre_allocated_buffer IN OUT T_LOCATION_LIST,
        p_location_data_buffer IN OUT T_LOCATION_BASIC_LIST
    ) IS
    BEGIN
        add_location_batch(p_amount, p_location_pre_allocated_buffer, p_location_data_buffer);
        log_timestamp('Adding Location Batch');

        FOR i IN 1..p_amount LOOP
                p_shop_pre_allocated_buffer(i) := random_shop(p_location_data_buffer(i));
            end loop;
        FORALL i IN 1..p_amount
            INSERT INTO DELHAIZESHOPS (LOCATIONID, NAME, PHONENUMBER, FACEBOOK)
            VALUES (
                       p_shop_pre_allocated_buffer(i).LOCATIONID,
                       p_shop_pre_allocated_buffer(i).NAME,
                       p_shop_pre_allocated_buffer(i).PHONENUMBER,
                       p_shop_pre_allocated_buffer(i).FACEBOOK
                   );
        log_timestamp('Adding store batch');

    END;

    -- =============================
    -- == Multiple Batch Functions ==
    -- =============================

    PROCEDURE add_discounts(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        v_discount_pre_allocated_buffer t_discount_list := t_discount_list();
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left PLS_INTEGER;
        v_id_list T_INT_LIST := T_INT_LIST();
        v_batch_size PLS_INTEGER := p_batch_size;
    BEGIN
        IF p_batch_size = 0 THEN v_batch_size := p_amount; END IF;
        v_amount_of_full_cycles :=  TRUNC(p_amount / v_batch_size);
        v_amount_left := MOD(p_amount, v_batch_size);

        v_id_list.extend(v_batch_size);
        v_discount_pre_allocated_buffer.extend(v_batch_size);

        FOR i IN 1..v_amount_of_full_cycles LOOP
            add_discount_batch(v_batch_size, v_discount_pre_allocated_buffer);
        end loop;
        IF v_amount_left = 0 THEN RETURN; END IF;
        add_discount_batch(v_amount_left, v_discount_pre_allocated_buffer);
    end;



    -- Niet gebruiken: automatisch bij stores en customers
    /*

    PROCEDURE add_locations(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER)
        IS
        v_location_pre_allocated_buffer t_location_list := t_location_list();
        v_amount_of_full_cycles PLS_INTEGER := TRUNC(p_amount / p_batch_size);
        v_amount_left PLS_INTEGER := MOD(p_amount, p_batch_size);
        v_id_list T_INT_LIST := T_INT_LIST();
    BEGIN
        v_location_pre_allocated_buffer.extend(p_batch_size);
        v_id_list.extend(p_batch_size);

        FOR i in 1..v_amount_of_full_cycles LOOP
            add_location_batch(p_batch_size, v_location_pre_allocated_buffer, v_id_list);
        end loop;
        add_location_batch(v_amount_left, v_location_pre_allocated_buffer, v_id_list);
    END;
    */

    PROCEDURE add_stores(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0)
    IS
        v_shop_buffer T_SHOP_LIST := T_SHOP_LIST();
        v_location_buffer T_LOCATION_LIST := T_LOCATION_LIST();
        v_location_data_buffer T_LOCATION_BASIC_LIST := T_LOCATION_BASIC_LIST();
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left PLS_INTEGER;
        v_batch_size PLS_INTEGER := p_batch_size;
    BEGIN
        IF p_batch_size = 0 THEN v_batch_size := p_amount; END IF;
        v_amount_of_full_cycles := TRUNC(p_amount / v_batch_size);
        v_amount_left := MOD(p_amount, v_batch_size);

        v_shop_buffer.extend(v_batch_size);
        v_location_buffer.extend(v_batch_size);
        v_location_data_buffer.extend(v_batch_size);

        FOR i in 1..v_amount_of_full_cycles LOOP
            add_shop_batch_with_locations(v_batch_size, v_shop_buffer, v_location_buffer, v_location_data_buffer);
        end loop;
        IF v_amount_left = 0 THEN RETURN; END IF;
        add_shop_batch_with_locations(v_amount_left, v_shop_buffer, v_location_buffer, v_location_data_buffer);
    END;

    PROCEDURE add_products(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        v_product_buffer T_PRODUCT_LIST := T_PRODUCT_LIST();
        v_batch_size PLS_INTEGER := p_batch_size;
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left PLS_INTEGER;
    BEGIN
        IF p_batch_size = 0 THEN v_batch_size := p_amount; END IF;
        v_amount_of_full_cycles := TRUNC(p_amount / v_batch_size);
        v_amount_left := MOD(p_amount, v_batch_size);

        v_product_buffer.extend(v_batch_size);

        FOR i in 1..v_amount_of_full_cycles LOOP
            add_product_batch(v_batch_size, v_product_buffer);
        end loop;
        IF v_amount_left = 0 THEN RETURN; END IF;
        add_product_batch(v_amount_left, v_product_buffer);
    END;

    PROCEDURE add_promos(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        v_promo_buffer T_PROMO_LIST := T_PROMO_LIST();
        v_batch_size PLS_INTEGER := p_batch_size;
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left PLS_INTEGER;
    BEGIN
        IF p_batch_size = 0 THEN v_batch_size := p_amount; END IF;
        v_amount_of_full_cycles := TRUNC(p_amount / v_batch_size);
        v_amount_left := MOD(p_amount, v_batch_size);

        v_promo_buffer.extend(v_batch_size);

        FOR i in 1..v_amount_of_full_cycles LOOP
            add_promo_batch(v_batch_size, v_promo_buffer);
        end loop;
        IF v_amount_left = 0 THEN RETURN; END IF;
        add_promo_batch(v_amount_left, v_promo_buffer);
    END;


    PROCEDURE add_offers(p_amount IN PLS_INTEGER, p_shop_ids IN T_INT_LIST, p_product_ids IN T_INT_LIST, p_promo_ids IN T_INT_LIST, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        v_offer_buffer T_OFFER_LIST := T_OFFER_LIST();
        v_batch_size PLS_INTEGER := p_batch_size;
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left PLS_INTEGER;
    BEGIN
        IF p_batch_size = 0 THEN v_batch_size := p_amount; END IF;
        v_amount_of_full_cycles := TRUNC(p_amount / v_batch_size);
        v_amount_left := MOD(p_amount, v_batch_size);

        v_offer_buffer.extend(v_batch_size);
        log_timestamp('Generating buffer for offers');

        FOR i in 1..v_amount_of_full_cycles LOOP
            add_offer_batch(v_batch_size, p_shop_ids, p_product_ids, p_promo_ids, v_offer_buffer);
        end loop;
        IF v_amount_left = 0 THEN RETURN; END IF;
        add_offer_batch(v_amount_left, p_shop_ids, p_product_ids, p_promo_ids, v_offer_buffer);
    END;


    PROCEDURE ADD_S1_ALL(
        p_amount_abc IN PLS_INTEGER,
        p_amount_offers IN PLS_INTEGER
    ) IS
        v_shop_ids T_INT_LIST := T_INT_LIST();
        v_promo_ids T_INT_LIST := T_INT_LIST();
        v_product_ids T_INT_LIST := T_INT_LIST();
    BEGIN
        log_timestamp('Start S1');

        add_products(p_amount_abc);
        log_timestamp('Adding Products');

        add_stores(p_amount_abc);
        log_timestamp('Adding Stores');

        add_promos(p_amount_abc);
        log_timestamp('Adding Promos');

        SELECT SHOPID BULK COLLECT INTO v_shop_ids FROM DELHAIZESHOPS;
        SELECT PROMOID BULK COLLECT INTO v_promo_ids FROM PROMOS;
        SELECT PRODUCTID BULK COLLECT INTO v_product_ids FROM PRODUCTS;
        log_timestamp('Collecting IDs');

        add_offers(p_amount_offers, v_shop_ids, v_product_ids, v_promo_ids);
        log_timestamp('Adding Offers');

    END;

END;







-- Test above functions
/*

DECLARE
    v_discount DISCOUNTS%rowtype;
BEGIN
    FOR a IN 1..10 LOOP
        v_discount := random_discount();
        INSERT INTO DISCOUNTS(DISCOUNTPERCENTAGE, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE)
        VALUES (v_discount.DISCOUNTPERCENTAGE, v_discount.DISCOUNTSTARTSFROMQUANTITY, v_discount.DISCOUNTISREPEATABLE);
    END LOOP;
END;
 */



BEGIN
    PKG_S2_DELHAIZE.EMPTY_TABLES();

    EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS DISABLE CONSTRAINT LOCATIONS_SHOPS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT PRODUCTS_OFFERS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT PROMO_OFFERS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE OFFERS DISABLE CONSTRAINT SHOPS_OFFERS_FK';

    EXECUTE IMMEDIATE 'TRUNCATE TABLE LOCATIONS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE DELHAIZESHOPS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE PRODUCTS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE PROMOS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE OFFERS';

    EXECUTE IMMEDIATE 'ALTER TABLE LOCATIONS MODIFY (LOCATIONID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
    EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS MODIFY (SHOPID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
    EXECUTE IMMEDIATE 'ALTER TABLE PRODUCTS MODIFY (PRODUCTID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
    EXECUTE IMMEDIATE 'ALTER TABLE PROMOS MODIFY (PROMOID GENERATED ALWAYS AS IDENTITY (START WITH 1))';

    EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS ENABLE CONSTRAINT LOCATIONS_SHOPS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT PRODUCTS_OFFERS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT PROMO_OFFERS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE OFFERS ENABLE CONSTRAINT SHOPS_OFFERS_FK';

end;

ALTER PACKAGE PKG_SAMEN_DELHAIZE COMPILE BODY;

DECLARE
BEGIN
    PKG_SAMEN_DELHAIZE.ADD_S1_ALL(4000, 45000);
end;



SELECT COUNT(*) FROM OFFERS;

SELECT * FROM DELHAIZESHOPS S
         JOIN LOCATIONS L ON L.LOCATIONID = S.LOCATIONID
         FETCH FIRST 100 ROWS ONLY;

SELECT * FROM OFFERS O;



