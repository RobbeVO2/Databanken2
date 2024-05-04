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
        v_random_index := random_integer(0, p_string_list.COUNT - 1);
        RETURN p_string_list(v_random_index + 1);
    END;

    FUNCTION random_date( p_start_date IN DATE, p_period_in_days IN PLS_INTEGER)
    RETURN DATE IS
        v_random_days PLS_INTEGER;
    BEGIN
        v_random_days := random_integer(0, p_period_in_days);
        RETURN p_start_date + v_random_days;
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

    PROCEDURE add_discount_batch(p_amount IN PLS_INTEGER, v_discount_pre_allocated_buffer IN OUT t_discount_list, v_discount_id_buffer IN OUT T_INT_LIST)
    IS
    BEGIN
        FOR i IN 1..p_amount LOOP
            v_discount_pre_allocated_buffer(i) := random_discount();
        END LOOP;

        FORALL i IN 1..p_amount
            INSERT INTO DISCOUNTS(DISCOUNTPERCENTAGE, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE)
            VALUES (v_discount_pre_allocated_buffer(i).DISCOUNTPERCENTAGE, v_discount_pre_allocated_buffer(i).DISCOUNTSTARTSFROMQUANTITY, v_discount_pre_allocated_buffer(i).DISCOUNTISREPEATABLE)
            RETURNING DISCOUNTID BULK COLLECT INTO v_discount_id_buffer;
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
    END;


    PROCEDURE add_shop_batch_with_locations(
        p_amount IN PLS_INTEGER,
        p_shop_pre_allocated_buffer IN OUT T_SHOP_LIST,
        p_location_pre_allocated_buffer IN OUT T_LOCATION_LIST,
        p_location_data_buffer IN OUT T_LOCATION_BASIC_LIST
    ) IS
    BEGIN
        add_location_batch(p_amount, p_location_pre_allocated_buffer, p_location_data_buffer);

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

    END;

    -- =============================
    -- == Multiple Batch Functions ==
    -- =============================

    PROCEDURE add_discounts(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER)
        IS
        v_discount_pre_allocated_buffer t_discount_list := t_discount_list();
        v_amount_of_full_cycles PLS_INTEGER :=  TRUNC(p_amount / p_batch_size);
        v_amount_left PLS_INTEGER := MOD(p_amount, p_batch_size);
        v_id_list T_INT_LIST := T_INT_LIST();
    BEGIN
        v_id_list.extend(p_batch_size);
        v_discount_pre_allocated_buffer.extend(p_batch_size);

        FOR i IN 1..v_amount_of_full_cycles LOOP
            add_discount_batch(p_batch_size, v_discount_pre_allocated_buffer, v_id_list);
        end loop;
        add_discount_batch(v_amount_left, v_discount_pre_allocated_buffer, v_id_list);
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

    PROCEDURE add_stores(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 100000)
    IS
        v_shop_buffer T_SHOP_LIST := T_SHOP_LIST();
        v_location_buffer T_LOCATION_LIST := T_LOCATION_LIST();
        v_location_data_buffer T_LOCATION_BASIC_LIST := T_LOCATION_BASIC_LIST();
        v_amount_of_full_cycles PLS_INTEGER := TRUNC(p_amount / p_batch_size);
        v_amount_left PLS_INTEGER := MOD(p_amount, p_batch_size);
    BEGIN
        v_shop_buffer.extend(p_batch_size);
        v_location_buffer.extend(p_batch_size);
        v_location_data_buffer.extend(p_batch_size);

        FOR i in 1..v_amount_of_full_cycles LOOP
            add_shop_batch_with_locations(p_batch_size, v_shop_buffer, v_location_buffer, v_location_data_buffer);
        end loop;
        add_shop_batch_with_locations(v_amount_left, v_shop_buffer, v_location_buffer, v_location_data_buffer);
    END;


END;







-- Test above functions
/*
 DECLARE
BEGIN
    PKG_S2_DELHAIZE.EMPTY_TABLES();
END;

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

    EXECUTE IMMEDIATE 'TRUNCATE TABLE LOCATIONS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE DELHAIZESHOPS';

    EXECUTE IMMEDIATE 'ALTER TABLE DELHAIZESHOPS ENABLE CONSTRAINT LOCATIONS_SHOPS_FK';

end;
DECLARE
BEGIN
    FOR i in 1..20 LOOP
            DBMS_OUTPUT.PUT_LINE(PKG_SAMEN_DELHAIZE.RANDOM_DELHAIZE_NAME('meslele'));
    END LOOP;
        --PKG_SAMEN_DELHAIZE.ADD_DISCOUNTS(300000, 100000);
        --PKG_SAMEN_DELHAIZE.ADD_LOCATIONS(300000, 100000);
    PKG_SAMEN_DELHAIZE.ADD_STORES(10000);
end;

SELECT COUNT(*) FROM DISCOUNTS;

SELECT * FROM DELHAIZESHOPS S
         JOIN LOCATIONS L ON L.LOCATIONID = S.LOCATIONID
         FETCH FIRST 100 ROWS ONLY;



