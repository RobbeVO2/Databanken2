CREATE OR REPLACE PACKAGE BODY PKG_SAMEN_DELHAIZE AS
    -- =============================
    -- == Constants ==
    -- =============================

    c_store_prefix T_STRING_LIST := T_STRING_LIST('DELHAIZE SHOP & GO', 'DELHAIZE PROXY INT', 'DELHAIZE MAXI', 'DELHAIZE FRESH MARKET', 'DELHAIZE CITY', 'DELHAIZE DISCOUNT', 'DELHAIZE EXPRESS', 'DELHAIZE HYPER', 'DELHAIZE SUPERMARKET', 'DELHAIZE GOURMET');
    c_store_suffix T_STRING_LIST := T_STRING_LIST('City', 'Town', 'Village', 'Plaza', 'Square', 'Market', 'Junction', 'Mall', 'Corner', 'Center', 'Park');

    c_food_XYFREE_conditions T_STRING_LIST := T_STRING_LIST(
            'Buy %d Get One Free on select food items',
            'Buy %d, Get 1 Free on pasta and pasta sauce',
            'Buy %d, Get 2 Free on select snack items',
            'Buy any %d dairy products, Get 1 Free',
            'Buy any %d bottles of wine, Get 1 Free',
            'Buy %d, Get 1 Free on condiments and sauces',
            'Buy any %d snacks, Get 1 Free'
        );

    c_food_XYOFF_conditions T_STRING_LIST := T_STRING_LIST(
            'Buy %x, Get %y% off on cereal and granola bars',
            'Buy %x, Get 1 %y% off on vitamins and supplements',
            'Buy %x, Get %y% off on milk'
        );

    c_food_XOFF_conditions T_STRING_LIST := T_STRING_LIST(
            '%d% off all fruits and vegetables',
            'Save %d% on all frozen pizzas',
            'Save %d% on meat and poultry',
            'Save %d% on baby care essentials',
            '%d% off all bakery items'
        );

    c_non_food_XYFREE_conditions T_STRING_LIST := T_STRING_LIST(
            'Buy any %d household items, Get 1 Free',
            'Buy %d, Get 1 free on personal care products'
        );

    c_non_food_XYOFF_conditions T_STRING_LIST := T_STRING_LIST(
            'Buy %x, Get 1 %y% off on pet food and treats',
            'Buy %x, Get 1 %y% off on cleaning supplies',
            'Buy %x, Get 1 %y% off on household items'
        );

    c_non_food_XOFF_conditions T_STRING_LIST := T_STRING_LIST(
            '%d% off all cleaning supplies',
            'Save %d% on all personal care products',
            'Save %d% on select seasonal items'
        );

    c_first_names T_STRING_LIST := T_STRING_LIST(
            'John', 'Mary', 'James', 'Jennifer', 'Robert', 'Linda', 'Michael', 'Elizabeth', 'William', 'Patricia',
            'David', 'Barbara', 'Richard', 'Susan', 'Joseph', 'Jessica', 'Thomas', 'Sarah', 'Charles', 'Karen',
            'Christopher', 'Nancy', 'Daniel', 'Margaret', 'Matthew', 'Lisa', 'Anthony', 'Betty', 'Mark', 'Dorothy',
            'Paul', 'Sandra', 'Steven', 'Ashley', 'Andrew', 'Kimberly', 'Kenneth', 'Emily', 'George', 'Donna',
            'Joshua', 'Michelle', 'Kevin', 'Carol', 'Brian', 'Amanda', 'Edward', 'Melissa', 'Ronald', 'Deborah'
        );

    c_last_names T_STRING_LIST := T_STRING_LIST(
            'Smith', 'Johnson', 'Williams', 'Brown', 'Jones', 'Miller', 'Davis', 'Garcia', 'Rodriguez', 'Martinez',
            'Hernandez', 'Lopez', 'Gonzalez', 'Wilson', 'Anderson', 'Thomas', 'Taylor', 'Moore', 'Jackson', 'Martin',
            'Lee', 'Perez', 'Thompson', 'White', 'Harris', 'Sanchez', 'Clark', 'Ramirez', 'Lewis', 'Robinson',
            'Walker', 'Young', 'Hall', 'Allen', 'King', 'Wright', 'Scott', 'Torres', 'Nguyen', 'Hill', 'Flores',
            'Green', 'Adams', 'Nelson', 'Baker', 'Hall', 'Rivera', 'Campbell', 'Mitchell', 'Carter'
        );

    c_email_suffixes T_STRING_LIST := T_STRING_LIST(
            'gmail.com', 'yahoo.com', 'outlook.com', 'hotmail.com', 'aol.com', 'icloud.com'
        );

    c_titles T_STRING_LIST := T_STRING_LIST(
            'Mr', 'Dr', 'Mrs', 'Prof', 'ESQ', 'Messrs', 'Rev', 'Lord', 'Lady', 'Sir', 'St', 'Mme'
        );

    c_offer_special_conditions T_STRING_LIST := T_STRING_LIST(
            'Box damaged', 'Open box', 'Missing manual', 'Slight scratch on surface', 'Display model', 'Last one in stock',
            'Returned item', 'Refurbished', 'Minor cosmetic defect', 'Sample product', 'Expiry date: June 2024',
            'Missing accessories', 'Dented packaging', 'Floor model', 'Pre-owned', 'Demo unit', 'Missing original packaging',
            'Imperfect', 'Pre-loved', 'Damaged label', 'Final clearance', 'Damaged during shipping', 'Slightly used',
            'Limited warranty', 'Missing parts', 'No box', 'No returns', 'No refunds', 'Irregular size','Ex-demo',
            'Scratched lens', 'Missing batteries', 'Scratched casing', 'Open package', 'Missing tags', 'Irregular color',
            'Display box', 'Marked down', 'No original packaging', 'Irregular shape', 'Custom order canceled',
            'Slightly discolored', 'No tags', 'Damaged during handling', 'Broken seal', 'Returned with minor defect',
            'Open seal', 'Irregular texture', 'Irregular pattern', 'Final sale', 'Irregular fit', 'Irregular material',
            'Missing cord', 'Irregular weight', 'Irregular finish', 'Irregular flavor', 'Irregular scent', 'Missing lid',
            'Damaged hinge', 'Missing strap', 'Broken zipper'
        );
    c_type_options T_STRING_LIST := T_STRING_LIST('Limited ', 'Comprehensive ', 'Extended ', 'Basic ', 'Full ');
    c_description_options T_STRING_LIST := T_STRING_LIST('Warranty ', 'Guarantee ', 'Coverage ', 'Service Plan ', 'Protection Plan ');
    c_status_options T_STRING_LIST := T_STRING_LIST('Included', 'Available', 'Not included', 'Optional', 'Expired');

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
            'United States',    'Canada',       'Australia',    'United Kingdom',   'Germany',  'France',       'Italy',        'Spain',    'Japan',        'China',
            'Brazil',           'India',        'Russia',       'South Africa',     'Mexico',   'Argentina',    'South Korea',  'Turkey',   'Indonesia',    'Nigeria',
            'Saudi Arabia',     'Egypt',        'Pakistan',     'Iran',             'Vietnam',  'Philippines',  'Bangladesh',   'Thailand', 'Colombia',     'Ukraine',
            'Belgium',          'Netherlands'
        );

    c_food_description_prefix T_STRING_LIST := T_STRING_LIST(
            'Crisp', 'Juicy', 'Organic', 'Locally sourced', 'Vibrant colors', 'Farm-fresh',
            'Creamy', 'Rich', 'Farm-fresh', 'Free-range', 'Calcium-rich', 'Pasture-raised',
            'Tender', 'Succulent', 'Prime cuts', 'Wild-caught', 'Hormone-free', 'Marbled',
            'Fluffy', 'Aromatic', 'Freshly baked', 'Artisanal', 'Crispy crust', 'Soft center',
            'Nutritious', 'Versatile', 'Premium quality', 'Non-GMO', 'Shelf-stable', 'Authentic flavors',
            'Convenient', 'Quick to prepare', 'Flash-frozen', 'Gourmet selection', 'Preservative-free',
            'Individually packed',
            'Refreshing', 'Energizing', 'Pure ingredients', 'Crafted flavors', 'Artisanal brewing', 'Hydrating',
            'Irresistible', 'Crunchy', 'Indulgent', 'Guilt-free options', 'Handcrafted', 'Bursting with flavor'
        );

    c_non_food_description_prefix T_STRING_LIST := T_STRING_LIST(
            'Effective', 'Eco-friendly', 'Biodegradable', 'Multi-purpose', 'Fresh scent', 'Gentle on surfaces',
            'Nourishing', 'Dermatologist-tested', 'Luxurious', 'Hypoallergenic', 'Cruelty-free', 'Restorative'
        );

    c_food_manufacturers T_STRING_LIST := T_STRING_LIST(
            'Nestlé', 'Kellogg''s', 'Unilever', 'Kraft Heinz Company', 'General Mills',
            'Danone', 'Mondelez International', 'Mars, Incorporated', 'PepsiCo', 'The Coca-Cola Company',
            'Ferrero', 'Conagra Brands', 'Campbell Soup Company', 'The J.M. Smucker Company',
            'McCormick & Company', 'Cargill', 'Tyson Foods', 'Frito-Lay', 'Barilla Group',
            'Heineken N.V.', 'Nissin Foods', 'Ocean Spray Cranberries', 'McCain Foods', 'Grupo Bimbo',
            'Yakult Honsha Co., Ltd.', 'Perdue Farms', 'Dean Foods', 'Dole Food Company', 'Land O''Lakes',
            'Pinnacle Foods', 'The Hain Celestial Group', 'Suntory', 'Fyffes', 'Snyder''s-Lance',
            'Wrigley Company', 'Bob Evans Farms', 'Chobani', 'Foster Farms', 'Blue Diamond Growers',
            'Hormel', 'Diamond Foods', 'Gruma', 'Lancaster Colony', 'WhiteWave Foods', 'Big Heart Pet Brands',
            'Smucker''s', 'Hormel Foods Corporation', 'Post Holdings', 'Perrier', 'Saputo Inc.', 'Fonterra',
            'Calbee', 'Kerry Group', 'Orkla Group'
        );

    c_non_food_manufacturers T_STRING_LIST := T_STRING_LIST(
            'Procter & Gamble', 'Johnson & Johnson', 'Colgate-Palmolive Company', 'Kimberly-Clark Corporation',
            'SC Johnson',
            'Reckitt Benckiser Group', 'L''Oréal', 'The Clorox Company', 'Henkel AG & Co. KGaA', 'Beiersdorf AG',
            'Church & Dwight', 'Estée Lauder Companies', 'Coty, Inc.', 'Revlon', 'Coty Inc.', 'Avon Products',
            'Amway', 'Mary Kay Inc.', 'Nu Skin Enterprises', 'Herbalife', 'Tupperware Brands Corporation',
            'Newell Brands', 'The Yankee Candle Company', 'Spectrum Brands Holdings', 'Inter Parfums',
            'Elizabeth Arden',
            'Shiseido', 'Nu Skin Enterprises', 'L Brands', 'Ulta Beauty', 'Sally Beauty Holdings', 'Coty', 'Revlon'
        );

    c_food_measurement_units T_STRING_LIST := T_STRING_LIST(
            'Grams', 'Kilograms', 'Milligrams', 'Ounces', 'Pounds',
            'Liters', 'Milliliters', 'Fluid ounces', 'Gallons',
            'Pieces', 'Packs', 'Bottles', 'Cans', 'Jars'
        );
    c_non_food_measurement_units T_STRING_LIST := T_STRING_LIST(
            'Kilograms', 'Pieces', 'Packs', 'Bottles', 'Boxes', 'Cartons'
        );

    TYPE t_table_count IS RECORD
                          (
                              TABLENAME VARCHAR2(30),
                              COUNT     PLS_INTEGER
                          );
    TYPE t_table_counts IS TABLE OF t_table_count;

    c_table_counts t_table_counts := t_table_counts(
        t_table_count('ITEMS', 0),
        t_table_count('OFFERS', 0),
        t_table_count('CUSTOMERS', 0),
        t_table_count('TRANSACTIONS', 0),
        t_table_count('DISCOUNTS', 0),
        t_table_count('DELHAIZESHOPS', 0),
        t_table_count('PRODUCTS', 0),
        t_table_count('LOCATIONS', 0),
        t_table_count('PROMOS', 0)
        );

    TYPE t_customer_data IS RECORD
                            (
                                CUSTOMERID PLS_INTEGER,
                                BIRTHDATE  DATE
                            );
    TYPE t_customer_data_list IS TABLE OF t_customer_data;

    -- =============================
    -- == Timestamp ==
    -- =============================

    g_timestamp TIMESTAMP := CURRENT_TIMESTAMP;

    FUNCTION timestamp_diff(a timestamp, b timestamp)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT(day from (a - b)) * 24 * 60 * 60 +
               EXTRACT(hour from (a - b)) * 60 * 60 +
               EXTRACT(minute from (a - b)) * 60 +
               EXTRACT(second from (a - b));
    END;

    PROCEDURE log_timestamp(p_text IN VARCHAR2, p_amount PLS_INTEGER DEFAULT 0) IS
        v_dt     NUMBER;
        v_number VARCHAR2(20) := RPAD(' ', 20);
    BEGIN
        IF p_amount != 0 THEN v_number := RPAD(p_amount || ' Rows Inserted', 20); END IF;
        v_dt := timestamp_diff(CURRENT_TIMESTAMP, g_timestamp);
        g_timestamp := CURRENT_TIMESTAMP;
        DBMS_OUTPUT.PUT_LINE('[Timestamp] ' || RPAD(p_text, 50) || v_number || TO_CHAR(1000 * v_dt, '9999990.0') || ' ms');
    END;

    PROCEDURE init_table_counts IS
    BEGIN
        FOR i IN 1..c_table_counts.COUNT LOOP
            EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM ' || c_table_counts(i).TABLENAME INTO c_table_counts(i).COUNT;
            DBMS_OUTPUT.PUT_LINE('Table ' || RPAD(c_table_counts(i).TABLENAME, 15) || ' has ' || RPAD(c_table_counts(i).COUNT, 8) || ' rows');
        end loop;
    END;

    PROCEDURE log_timestamp_table(p_text IN VARCHAR2, p_table IN VARCHAR2) IS
        v_count PLS_INTEGER;
        v_previous_count PLS_INTEGER;
    BEGIN
        EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM ' || p_table INTO v_count;
        FOR i IN 1..c_table_counts.COUNT LOOP
            IF lower(c_table_counts(i).TABLENAME) = lower(p_table) THEN
                v_previous_count := c_table_counts(i).COUNT;
                c_table_counts(i).COUNT := v_count;
            end if;
        end loop;

        log_timestamp(p_text, v_count - v_previous_count);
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

    FUNCTION random_date_after(p_start_date IN DATE, p_min_days_after IN PLS_INTEGER, p_max_days_after IN PLS_INTEGER)
        RETURN DATE IS
        v_random_days PLS_INTEGER;
    BEGIN
        v_random_days := random_integer(p_min_days_after, p_max_days_after);
        RETURN p_start_date + v_random_days;
    END;

    FUNCTION random_date_between_years(startYear IN PLS_INTEGER, endYear IN PLS_INTEGER)
        RETURN DATE IS
        v_start_date    DATE        := TO_DATE(startYear || '-01-01', 'YYYY-MM-DD');
        v_days_in_range PLS_INTEGER := 365 * (endYear - startYear);
    BEGIN
        return random_date_after(v_start_date, 0, v_days_in_range);
    END;


    FUNCTION random_ids(
        p_count IN PLS_INTEGER,
        p_ids IN T_INT_LIST
    ) RETURN T_INT_LIST
        IS
        v_unique_ids   T_INT_LIST := T_INT_LIST();
        v_shuffled_ids T_INT_LIST := T_INT_LIST();
        v_index        PLS_INTEGER;
    BEGIN
        v_unique_ids.extend(p_count);
        v_shuffled_ids := p_ids;
        FOR i IN 1..v_shuffled_ids.COUNT LOOP
            v_index := random_integer(i, v_shuffled_ids.COUNT);
            IF i != v_index THEN
                v_shuffled_ids(i) := v_shuffled_ids(v_index);
                v_shuffled_ids(v_index) := p_ids(i);
            END IF;
        END LOOP;

        FOR i IN 1..p_count LOOP
            v_unique_ids(i) := v_shuffled_ids(i);
        END LOOP;

        RETURN v_unique_ids;
    END;


    -- =============================
    -- == Specific Randomizer Helpers ==
    -- =============================


    FUNCTION random_warranty
        RETURN VARCHAR2 IS
        v_warranty_days PLS_INTEGER;
        v_type          VARCHAR2(30) := random_string_from_list(c_type_options);
        v_description   VARCHAR2(30) := random_string_from_list(c_description_options);
        v_status        VARCHAR2(30) := random_string_from_list(c_status_options);
    BEGIN
        v_warranty_days := random_integer(3, 180);
        return (v_warranty_days || '-day ' || v_type || v_description || v_status);
    end;

    FUNCTION random_phone_number_prefix(p_country IN VARCHAR2) RETURN VARCHAR2 IS
        v_prefix VARCHAR2(4);
    BEGIN
        CASE p_country
            WHEN 'United States' THEN v_prefix := '+1';
            WHEN 'Canada' THEN v_prefix := '+1';
            WHEN 'Australia' THEN v_prefix := '+61';
            WHEN 'United Kingdom' THEN v_prefix := '+44';
            WHEN 'Germany' THEN v_prefix := '+49';
            WHEN 'France' THEN v_prefix := '+33';
            WHEN 'Italy' THEN v_prefix := '+39';
            WHEN 'Spain' THEN v_prefix := '+34';
            WHEN 'Japan' THEN v_prefix := '+81';
            WHEN 'China' THEN v_prefix := '+86';
            WHEN 'Brazil' THEN v_prefix := '+55';
            WHEN 'India' THEN v_prefix := '+91';
            WHEN 'Russia' THEN v_prefix := '+7';
            WHEN 'South Africa' THEN v_prefix := '+27';
            WHEN 'Mexico' THEN v_prefix := '+52';
            WHEN 'Argentina' THEN v_prefix := '+54';
            WHEN 'South Korea' THEN v_prefix := '+82';
            WHEN 'Turkey' THEN v_prefix := '+90';
            WHEN 'Indonesia' THEN v_prefix := '+62';
            WHEN 'Nigeria' THEN v_prefix := '+234';
            WHEN 'Saudi Arabia' THEN v_prefix := '+966';
            WHEN 'Egypt' THEN v_prefix := '+20';
            WHEN 'Pakistan' THEN v_prefix := '+92';
            WHEN 'Iran' THEN v_prefix := '+98';
            WHEN 'Vietnam' THEN v_prefix := '+84';
            WHEN 'Philippines' THEN v_prefix := '+63';
            WHEN 'Bangladesh' THEN v_prefix := '+880';
            WHEN 'Thailand' THEN v_prefix := '+66';
            WHEN 'Colombia' THEN v_prefix := '+57';
            WHEN 'Ukraine' THEN v_prefix := '+380';
            WHEN 'Netherlands' THEN v_prefix := '+31';
            ELSE v_prefix := '+324';
            END CASE;
        RETURN v_prefix;
    END random_phone_number_prefix;

    FUNCTION random_phone_number(p_country IN VARCHAR2) RETURN VARCHAR2 IS
        v_prefix VARCHAR2(4);
    BEGIN
        v_prefix := random_phone_number_prefix(p_country);
        RETURN v_prefix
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

    FUNCTION random_promo_condition(p_promotype IN PLS_INTEGER, p_for_food IN BOOLEAN, p_start_quan IN PLS_INTEGER, p_percentage IN PLS_INTEGER) RETURN VARCHAR2 IS
        v_condition VARCHAR2(55);
    BEGIN
        CASE p_promotype --1 = XYFREE, 2 = XYOFF, 3 = XOFF
            WHEN 1 THEN
                IF p_for_food THEN
                    v_condition := random_string_from_list(c_food_XYFREE_conditions);
                ELSE
                    v_condition := random_string_from_list(c_non_food_XYFREE_conditions);
                END IF;
                v_condition := REPLACE(v_condition, '%d', to_char(p_start_quan));
            WHEN 2 THEN
                IF p_for_food THEN
                    v_condition := random_string_from_list(c_food_XYOFF_conditions);
                ELSE
                    v_condition := random_string_from_list(c_non_food_XYOFF_conditions);
                END IF;
                v_condition := REPLACE(v_condition, '%x', to_char(p_start_quan));
                v_condition := REPLACE(v_condition, '%y', to_char(p_percentage));
            ELSE
                IF p_for_food THEN
                    v_condition := random_string_from_list(c_food_XOFF_conditions);
                ELSE
                    v_condition := random_string_from_list(c_non_food_XOFF_conditions);
                END IF;
                v_condition := REPLACE(v_condition, '%d', to_char(p_percentage));
            END CASE;
        RETURN v_condition;
    END;

    FUNCTION random_delhaize_name(p_town_name IN VARCHAR2) RETURN VARCHAR2 IS
    BEGIN
        return random_string_from_list(c_store_prefix) || ' ' || p_town_name || ' ' ||
               random_string_from_list(c_store_suffix);
    END;

    FUNCTION random_product_description(p_is_food IN BOOLEAN, p_name IN VARCHAR2) RETURN VARCHAR2 IS
        v_description VARCHAR2(60);
    BEGIN
        IF p_is_food THEN
            v_description := random_string_from_list(c_food_description_prefix) || ' ' || p_name;
        ELSE
            v_description := random_string_from_list(c_non_food_description_prefix) || ' ' || p_name;
        END IF;
        RETURN v_description;
    END;

    FUNCTION random_product_manufacturer(p_is_food IN BOOLEAN) RETURN VARCHAR2 IS
        v_manufacturer VARCHAR2(32);
    BEGIN
        IF p_is_food THEN
            v_manufacturer := random_string_from_list(c_food_manufacturers);
        ELSE
            v_manufacturer := random_string_from_list(c_non_food_manufacturers);
        END IF;
        return v_manufacturer;
    END;

    FUNCTION random_product_measurment_unit(p_is_food IN BOOLEAN) RETURN VARCHAR2 IS
        v_unit VARCHAR2(12);
    BEGIN
        IF p_is_food THEN
            v_unit := random_string_from_list(c_food_measurement_units);
        ELSE
            v_unit := random_string_from_list(c_non_food_measurement_units);
        END IF;
        return v_unit;
    END;

    FUNCTION random_product_quantity(p_is_food IN BOOLEAN, p_measurement_unit IN VARCHAR2) RETURN PLS_INTEGER IS
        v_quantity PLS_INTEGER;
    BEGIN
        IF p_is_food THEN
            IF lower(p_measurement_unit) IN ('grams', 'milligrams', 'ounces', 'milliliters') THEN
                v_quantity := random_integer(15, 1500);
                ELSE
                v_quantity := random_integer(1, 20);
            END IF;
        ELSE
            IF lower(p_measurement_unit) = 'Kilograms' THEN
                v_quantity := random_integer(5, 50);
            ELSE
                IF random_bool(10) THEN --ussualy non-food items that are sold per non wieght unit are sold 1 of their unit
                    v_quantity := random_integer(2, 12);
                ELSE
                    v_quantity := 1;
                END IF;
            END IF;
        END IF;
        return v_quantity;
    END;


    -- =============================
    -- == Single Random Rows ==
    -- =============================

    FUNCTION random_customer(p_location IN T_LOCATION_BASIC_INFO)
        RETURN T_CUSTOMER_REC IS
        v_customer T_CUSTOMER_REC;
        v_first_name VARCHAR2(12);
        v_last_name VARCHAR2(20);
    BEGIN
        v_first_name := random_string_from_list(c_first_names);
        v_last_name := random_string_from_list(c_last_names);

        v_customer.LOCATIONID := p_location.locationId;
        v_customer.PHONENUMBER := random_phone_number(p_location.country);
        v_customer.FIRSTNAME := v_first_name;
        v_customer.LASTNAME := v_last_name;
        if random_bool(50) THEN
            v_customer.password := v_last_name ||  '?'  || TO_CHAR(random_integer(1, 99999));
        ELSE
            v_customer.password := v_last_name ||  TO_CHAR(random_integer(1, 99999)) || '!';
        end if;
        v_customer.EMAIL := v_first_name || '.'  || v_last_name || '@' ||  random_string_from_list(c_email_suffixes);
        v_customer.BIRTHDATE := random_date_between_years(1950, 2010);
        v_customer.TITLE := random_string_from_list(c_titles);
        v_customer.CUSTOMERPOINTS := random_integer(0, 300);
        v_customer.EMAILVALIDATED := random_bool_char(90);
        v_customer.TELVALIDATED := random_bool_char(90);
        return v_customer;
    END;

    FUNCTION random_transaction(p_customer_id IN PLS_INTEGER, p_customer_birth_date IN DATE)
    RETURN T_TRANSACTION_REC IS
        v_transaction T_TRANSACTION_REC;
    BEGIN
        v_transaction.TRANSACTIONDATE := random_date_after(p_customer_birth_date, 365 * 14, 365 * 80);
        v_transaction.CUSTOMERID := p_customer_id;
        return v_transaction;
    END;

    FUNCTION random_item(p_transaction_id IN PLS_INTEGER, p_offer_basic_list IN T_OFFER_BASIC_LIST, p_discount_list IN T_INT_LIST)
        RETURN T_ITEM_REC IS
        v_item        T_ITEM_REC;
        v_offer       T_OFFER_BASIC_INFO;
        v_offer_index PLS_INTEGER;
    BEGIN
        v_offer_index := random_integer(1, p_offer_basic_list.COUNT);
        v_offer := p_offer_basic_list(v_offer_index);
        v_item.PRODUCTID := v_offer.PRODUCTID;
        v_item.STARTDATE := v_offer.STARTDATE;
        v_item.SHOPID := v_offer.SHOPID;
        v_item.DISCOUNTID := p_discount_list(random_integer(1, p_discount_list.COUNT));
        v_item.TRANSACTIONID := p_transaction_id;
        v_item.EXPIRATIONDATE := random_date_after(v_offer.STARTDATE, 100, 150);
        v_item.WARRANTYINFO := random_warranty();
        return v_item;
    END;

    FUNCTION random_product
        RETURN t_product_rec IS
        v_product T_PRODUCT_REC;
        v_is_food BOOLEAN;
        v_name    VARCHAR2(18);
        v_unit    VARCHAR2(12);
    BEGIN
        v_is_food := random_bool(75);
        v_name := 'Product ' || random_integer(0, 1000000000);
        v_unit := random_product_measurment_unit(v_is_food);

        v_product.NAME := v_name;
        v_product.MEASUREMENTUNIT := v_unit;

        v_product.DESCRIPTION := random_product_description(v_is_food, v_name);
        v_product.MANUFACTURER := random_product_manufacturer(v_is_food);
        v_product.QUANTITY := random_product_quantity(v_is_food, v_unit);

        IF v_is_food THEN
            v_product.NUTRISCORE := random_string_from_list(T_STRING_LIST('A', 'B', 'C', 'D', 'E'));
        END IF;
        IF v_is_food THEN
            v_product.PRODUCTIONPRICE := random_double(0.5, 5.0);
        ELSE
            v_product.PRODUCTIONPRICE := random_double(1.0, 50.0);
        END IF;
        return v_product;
    END;

    FUNCTION random_promo
        RETURN T_PROMO_REC IS
        v_promo          T_PROMO_REC;
        v_percentage     PLS_INTEGER;
        v_startQuan      PLS_INTEGER;
        v_promoTypeIndex PLS_INTEGER;
        v_for_food       BOOLEAN;
    BEGIN
        v_for_food := random_bool(75);
        v_promoTypeIndex := random_integer(1, 3);

        IF v_promoTypeIndex = 1 THEN
            v_percentage := 100;
        ELSE
            v_percentage := random_integer(1, 15) * 5;
        end if;
        IF v_promoTypeIndex = 3 THEN
            v_startQuan := 1;
        ELSE
            v_startQuan := random_integer(2, 6);
        end if;

        v_promo.PERCENTAGE := v_percentage;
        v_promo.STARTINGQUANTITY := v_startQuan;
        v_promo.CONDITION := random_promo_condition(v_promoTypeIndex, v_for_food, v_startQuan, v_percentage);
        return v_promo;
    END;

    FUNCTION random_offer_with(p_shop_id IN PLS_INTEGER, p_product_id IN PLS_INTEGER, p_start_date IN DATE, p_end_date IN DATE, p_promo_id_list T_INT_LIST)
        RETURN T_OFFER_REC IS
        v_offer  T_OFFER_REC;
        v_date   DATE;
        v_random PLS_INTEGER := random_integer(1, 1000000);
        v_count  PLS_INTEGER := c_offer_special_conditions.COUNT;
    BEGIN
        v_date := p_start_date;
        v_offer.PRODUCTID := p_product_id;
        v_offer.SHOPID := p_shop_id;
        v_offer.STARTDATE := v_date;
        if (random_bool(40)) THEN
            v_offer.PROMOID := random_int_from_list(p_promo_id_list);
        end if;
        v_offer.QUANTITY := 1 + MOD(v_random, 12);
        v_offer.ENDDATE := p_end_date;
        v_offer.PRICE := random_double(1, 10);
        v_offer.SPECIAL_CONDITION :=
                    c_offer_special_conditions(1 + MOD(v_random, v_count - 1)) || ' ' ||
                    c_offer_special_conditions(1 + MOD(v_random / v_count, v_count - 1)) || ' ' ||
                    c_offer_special_conditions(1 + MOD(v_random / (v_count * v_count), v_count - 1));
        return v_offer;
    END;


    FUNCTION random_offer(p_shop_id_list IN T_INT_LIST, p_product_id_list IN T_INT_LIST, p_promo_id_list T_INT_LIST)
        RETURN T_OFFER_REC IS
        v_date       DATE        := random_date_between_years(2000, 2020);
        v_end_date   DATE;
        v_shop_id    PLS_INTEGER := random_int_from_list(p_shop_id_list);
        v_product_id PLS_INTEGER := random_int_from_list(p_product_id_list);
    BEGIN
        v_end_date := random_date_after(v_date, 14, 28);
        return random_offer_with(v_shop_id, v_product_id, v_date, v_end_date, p_promo_id_list);
    END;

    FUNCTION random_shop(p_location IN T_LOCATION_BASIC_INFO)
        RETURN T_SHOP_REC IS
        v_shop T_SHOP_REC;
    BEGIN
        v_shop.LOCATIONID := p_location.LOCATIONID;
        v_shop.PHONENUMBER := random_phone_number(p_location.COUNTRY);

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
    -- == Single Inserts ==
    -- =============================

    FUNCTION add_single_location
    RETURN T_LOCATION_BASIC_INFO
    IS
        v_location T_LOCATION_REC := random_location();
        v_ret T_LOCATION_BASIC_INFO;
    BEGIN
        v_ret.CITY := v_location.CITY;
        v_ret.COUNTRY := v_location.COUNTRY;
        INSERT INTO LOCATIONS(STREET, HOUSENO, CITY, COUNTRY, BOXNR)
        VALUES(v_location.STREET, v_location.HOUSENO, v_location.CITY, v_location.COUNTRY, v_location.BOXNR)
        RETURNING LOCATIONID INTO v_ret.LOCATIONID;
        return v_ret;
    END;

    FUNCTION add_single_customer
    RETURN t_customer_data
    IS
        v_customer_data t_customer_data;
        v_location T_LOCATION_BASIC_INFO := add_single_location();
        v_customer T_CUSTOMER_REC := random_customer(v_location);
    BEGIN
        v_customer_data.BIRTHDATE := v_customer.BIRTHDATE;
        INSERT INTO CUSTOMERS(EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
        VALUES (v_customer.EMAIL, v_customer.CUSTOMERPOINTS, v_customer.PASSWORD, v_customer.TITLE, v_customer.FIRSTNAME, v_customer.LASTNAME, v_customer.PHONENUMBER, v_customer.BIRTHDATE, v_customer.TELVALIDATED, v_customer.EMAILVALIDATED, v_customer.LOCATIONID)
        RETURNING CUSTOMERID INTO v_customer_data.CUSTOMERID;
        return v_customer_data;
    END;

    FUNCTION add_single_transaction(p_customer t_customer_data)
    RETURN PLS_INTEGER IS
        v_transaction T_TRANSACTION_REC := random_transaction(p_customer.CUSTOMERID, p_customer.BIRTHDATE);
        v_id PLS_INTEGER;
    BEGIN
        INSERT INTO TRANSACTIONS(customerid, transactiondate) VALUES (v_transaction.customerid, v_transaction.transactiondate)
        RETURNING TRANSACTIONID INTO v_id;
        return v_id;
    END;

    FUNCTION add_single_discounts(amount IN PLS_INTEGER)
    RETURN T_INT_LIST IS
        ret T_INT_LIST := T_INT_LIST();
        v_discount T_DISCOUNT_REC;
    BEGIN
        FOR i IN 1..amount LOOP
            v_discount := random_discount();
            ret.extend();
            INSERT INTO DISCOUNTS(discountpercentage, discountstartsfromquantity, discountisrepeatable)
            VALUES(v_discount.discountpercentage, v_discount.discountstartsfromquantity, v_discount.discountisrepeatable)
            RETURNING DISCOUNTID INTO ret(i);
        end loop;
        return ret;
    END;

    PROCEDURE add_single_item(transactionId IN PLS_INTEGER, offers IN T_OFFER_BASIC_LIST, discounts IN T_INT_LIST)
    IS
        v_item T_ITEM_REC := random_item(transactionId, offers, discounts);
    BEGIN
        INSERT INTO ITEMS(transactionid, productid, shopid, startdate, discountid, expirationdate, warrantyinfo)
        VALUES(v_item.transactionid, v_item.productid, v_item.shopid, v_item.startdate, v_item.discountid, v_item.expirationdate, v_item.warrantyinfo);
    END;

    PROCEDURE bewijs_s2_m5(p_customers IN PLS_INTEGER, p_transactions_per_customer IN PLS_INTEGER, p_items_per_transaction IN PLS_INTEGER)
    IS
        v_discounts T_INT_LIST;
        v_customer t_customer_data;
        v_transation_id PLS_INTEGER;
        v_offers T_OFFER_BASIC_LIST;
    BEGIN
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
        log_timestamp('Begin S2 (no bulk)');

        v_discounts := add_single_discounts(200);
        log_timestamp_table('Added discounts', 'DISCOUNTS');

        SELECT PRODUCTID,SHOPID,STARTDATE BULK COLLECT INTO v_offers FROM OFFERS;
        log_timestamp('Selected offers');

        FOR customerIndex IN 1..p_customers LOOP
            v_customer := add_single_customer();
            FOR transactionIndex IN 1..p_transactions_per_customer LOOP
                v_transation_id := add_single_transaction(v_customer);
                FOR itemIndex IN 1..p_items_per_transaction LOOP
                    add_single_item(v_transation_id, v_offers, v_discounts);
                end loop;
            end loop;
        end loop;
        log_timestamp_table('Added Items (+ transactions/customers)', 'ITEMS');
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
            INSERT INTO PROMOS(CONDITION, PERCENTAGE, STARTINGQUANTITY)
            VALUES (PAB(i).CONDITION, PAB(i).PERCENTAGE, PAB(i).STARTINGQUANTITY);
    END;

    PROCEDURE add_offer_batch(p_amount IN PLS_INTEGER, p_shop_ids IN T_INT_LIST, p_product_ids IN T_INT_LIST, p_promo_ids IN T_INT_LIST, PAB IN OUT T_OFFER_LIST)
        IS
    BEGIN
        FOR i IN 1..p_amount LOOP
            PAB(i) := random_offer(p_shop_ids, p_product_ids, p_promo_ids);
        END LOOP;
        log_timestamp('Generating offers');

        FORALL i IN 1..p_amount
            INSERT INTO OFFERS(SHOPID, PRODUCTID, STARTDATE, PROMOID, QUANTITY, PRICE, ENDDATE)
            VALUES (PAB(i).SHOPID, PAB(i).PRODUCTID, PAB(i).STARTDATE, PAB(i).PROMOID, PAB(i).QUANTITY, PAB(i).PRICE, PAB(i).ENDDATE);
        log_timestamp_table('Inserting Offers', 'OFFERS');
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
        ;
    end;

    PROCEDURE add_location_batch(
        p_amount IN PLS_INTEGER,
        p_location_pre_allocated_buffer IN OUT T_LOCATION_LIST,
        p_buffer IN OUT T_LOCATION_BASIC_LIST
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
            RETURNING LOCATIONID,CITY,COUNTRY BULK COLLECT INTO p_buffer;
        log_timestamp_table('Inserting Locations', 'LOCATIONS');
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
        v_shop_buffer           T_SHOP_LIST           := T_SHOP_LIST();
        v_location_buffer       T_LOCATION_LIST       := T_LOCATION_LIST();
        v_location_data_buffer  T_LOCATION_BASIC_LIST := T_LOCATION_BASIC_LIST();
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left           PLS_INTEGER;
        v_batch_size            PLS_INTEGER           := p_batch_size;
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

    FUNCTION add_stores_single(p_amount IN PLS_INTEGER) RETURN T_INT_LIST
        IS
        v_store T_SHOP_REC;
        v_shop_ids T_INT_LIST := T_INT_LIST();
        v_location_basic_info T_LOCATION_BASIC_INFO := add_single_location();
    BEGIN

        v_shop_ids.extend(p_amount);
        FOR i IN 1..p_amount LOOP
                v_store := random_shop(v_location_basic_info);
                INSERT INTO DELHAIZESHOPS (LOCATIONID, NAME, PHONENUMBER, FACEBOOK)
                         VALUES (
                         v_store.LOCATIONID,
                         v_store.NAME,
                         v_store.PHONENUMBER,
                         v_store.FACEBOOK
                       )
                RETURNING SHOPID INTO v_shop_ids(i);
            END LOOP;
        RETURN v_shop_ids;
    END;

    PROCEDURE add_products(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        v_product_buffer        T_PRODUCT_LIST := T_PRODUCT_LIST();
        v_batch_size            PLS_INTEGER    := p_batch_size;
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left           PLS_INTEGER;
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

    FUNCTION add_products_single(p_amount IN PLS_INTEGER) RETURN T_INT_LIST
        IS
        v_product T_PRODUCT_REC;
        v_product_ids T_INT_LIST := T_INT_LIST();
    BEGIN
        v_product_ids.extend(p_amount);

        FOR i IN 1..p_amount LOOP
                v_product := random_product();
                INSERT INTO PRODUCTS(PRODUCTIONPRICE, NAME, QUANTITY, DESCRIPTION, MANUFACTURER, NUTRISCORE,
                                     MEASUREMENTUNIT)
                VALUES (v_product.PRODUCTIONPRICE,
                        v_product.NAME,
                        v_product.QUANTITY,
                        v_product.DESCRIPTION,
                        v_product.MANUFACTURER,
                        v_product.NUTRISCORE,
                        v_product.MEASUREMENTUNIT)
                RETURNING PRODUCTID INTO v_product_ids(i);
            END LOOP;
        RETURN v_product_ids;
    END;

    PROCEDURE add_promos(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        v_promo_buffer          T_PROMO_LIST := T_PROMO_LIST();
        v_batch_size            PLS_INTEGER  := p_batch_size;
        v_amount_of_full_cycles PLS_INTEGER;
        v_amount_left           PLS_INTEGER;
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

    FUNCTION add_promos_single(p_amount IN PLS_INTEGER) RETURN T_INT_LIST
        IS
        v_promo T_PROMO_REC;
        v_promo_ids T_INT_LIST := T_INT_LIST();
    BEGIN
        v_promo_ids.extend(p_amount);

        FOR i IN 1..p_amount LOOP
                v_promo := random_promo();
                INSERT INTO PROMOS (CONDITION, PERCENTAGE, STARTINGQUANTITY)
                VALUES (v_promo.CONDITION, v_promo.PERCENTAGE, v_promo.STARTINGQUANTITY)
                RETURNING PROMOID INTO v_promo_ids(i);
            END LOOP;

        RETURN v_promo_ids;
    END;

    PROCEDURE add_offers(p_amount IN PLS_INTEGER, p_shop_ids IN T_INT_LIST, p_product_ids IN T_INT_LIST,
                         p_promo_ids IN T_INT_LIST, p_batch_size IN PLS_INTEGER DEFAULT 0)
        IS
        PAB                     T_OFFER_LIST := T_OFFER_LIST();
        v_batch_size            PLS_INTEGER  := p_batch_size;
        v_amount_of_full_cycles PLS_INTEGER;
        v_leftover_start_index  PLS_INTEGER;
        v_random_rows           PLS_INTEGER;
        v_shop_ids              T_INT_LIST;
        v_product_ids           T_INT_LIST;
        v_current_shop_id       PLS_INTEGER;
        v_current_product_id    PLS_INTEGER;
        v_date                  DATE;
        v_end_date              DATE;
    BEGIN
        IF p_batch_size = 0 THEN v_batch_size := p_amount; END IF;
        v_amount_of_full_cycles := TRUNC(p_amount / v_batch_size);
        v_leftover_start_index := MOD(p_amount, v_batch_size);

        PAB.extend(p_amount);
        log_timestamp('Generating buffer for offers');

        v_random_rows := FLOOR(SQRT(p_amount/40));
        v_shop_ids := random_ids(v_random_rows, p_shop_ids);
        v_product_ids := random_ids(v_random_rows, p_product_ids);
        v_leftover_start_index := v_random_rows * v_random_rows * 40 + 1;

        FOR i IN 1..v_shop_ids.COUNT LOOP
            v_current_shop_id := v_shop_ids(i);
            FOR j IN 1..v_product_ids.COUNT LOOP
                v_date := random_date_between_years(2000, 2020);
                v_current_product_id := v_product_ids(j);
                FOR k IN 1..40 LOOP
                    v_end_date := random_date_after(v_date, 14, 28);
                    PAB(k + 40 * ((j-1) + (v_product_ids.COUNT * (i-1)))) := random_offer_with(v_current_shop_id, v_current_product_id, v_date + 1, v_end_date, p_promo_ids);
                    v_date := v_end_date;
                end loop;
            end loop;
        end loop;

        FOR i IN v_leftover_start_index..p_amount LOOP
                PAB(i) := random_offer(p_shop_ids, p_product_ids, p_promo_ids);
            END LOOP;
        log_timestamp('Generating offers');

        FORALL i IN 1..p_amount
            INSERT INTO OFFERS(SHOPID, PRODUCTID, STARTDATE, PROMOID, QUANTITY, PRICE, ENDDATE, SPECIAL_CONDITION)
            VALUES (PAB(i).SHOPID, PAB(i).PRODUCTID, PAB(i).STARTDATE, PAB(i).PROMOID, PAB(i).QUANTITY, PAB(i).PRICE, PAB(i).ENDDATE, PAB(i).SPECIAL_CONDITION);
        log_timestamp_table('Inserting Offers', 'OFFERS');
    END;

    PROCEDURE add_offers_single(p_amount IN PLS_INTEGER, p_shop_ids IN T_INT_LIST, p_product_ids IN T_INT_LIST,
                         p_promo_ids IN T_INT_LIST)
        IS
        v_current_shop_id       PLS_INTEGER;
        v_current_product_id    PLS_INTEGER;
        v_date                  DATE;
        v_end_date              DATE;
        v_offer                 T_OFFER_REC;
    BEGIN
        FOR i IN 1..p_amount LOOP
                v_current_shop_id := random_int_from_list(p_shop_ids);
                v_current_product_id := random_int_from_list(p_product_ids);
                v_date := random_date_between_years(2000, 2020);
                v_end_date := random_date_after(v_date, 14, 28);

                v_offer := random_offer_with(v_current_shop_id, v_current_product_id, v_date, v_end_date, p_promo_ids);

                INSERT INTO OFFERS(SHOPID, PRODUCTID, STARTDATE, PROMOID, QUANTITY, PRICE, ENDDATE, SPECIAL_CONDITION)
                VALUES (v_offer.SHOPID, v_offer.PRODUCTID, v_offer.STARTDATE, v_offer.PROMOID,
                        v_offer.QUANTITY, v_offer.PRICE, v_offer.ENDDATE, v_offer.SPECIAL_CONDITION);
            END LOOP;

        log_timestamp_table('Inserting Offers', 'OFFERS');
    END;

    PROCEDURE ADD_S1_ALL(
        p_amount_stores IN PLS_INTEGER,
        p_amount_products IN PLS_INTEGER,
        p_amount_promos IN PLS_INTEGER,
        p_amount_offers IN PLS_INTEGER
    ) IS
        v_shop_ids T_INT_LIST := T_INT_LIST();
        v_promo_ids T_INT_LIST := T_INT_LIST();
        v_product_ids T_INT_LIST := T_INT_LIST();
    BEGIN
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
        log_timestamp('Start S1');

        add_products(p_amount_stores);
        log_timestamp_table('Adding Products', 'PRODUCTS');

        add_stores(p_amount_products);
        log_timestamp_table('Adding Stores', 'DELHAIZESHOPS');

        add_promos(p_amount_promos);
        log_timestamp_table('Adding Promos', 'PROMOS');

        SELECT SHOPID BULK COLLECT INTO v_shop_ids FROM DELHAIZESHOPS;
        SELECT PROMOID BULK COLLECT INTO v_promo_ids FROM PROMOS;
        SELECT PRODUCTID BULK COLLECT INTO v_product_ids FROM PRODUCTS;
        log_timestamp('Collected IDs for Offers');

        add_offers(p_amount_offers, v_shop_ids, v_product_ids, v_promo_ids);
    END;

    PROCEDURE BEWIJS_S1_M5(
        p_amount_stores IN PLS_INTEGER,
        p_amount_products IN PLS_INTEGER,
        p_amount_promos IN PLS_INTEGER,
        p_amount_offers IN PLS_INTEGER
    ) IS
        v_shop_ids T_INT_LIST := T_INT_LIST();
        v_promo_ids T_INT_LIST := T_INT_LIST();
        v_product_ids T_INT_LIST := T_INT_LIST();
    BEGIN
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
        log_timestamp('Start S1 (no bulk)');

        v_product_ids := add_products_single(p_amount_stores);
        log_timestamp_table('Adding Products', 'PRODUCTS');

        v_shop_ids := add_stores_single(p_amount_products);
        log_timestamp_table('Adding Stores', 'DELHAIZESHOPS');

        v_promo_ids := add_promos_single(p_amount_promos);
        log_timestamp_table('Adding Promos', 'PROMOS');

        log_timestamp('Collected IDs for Offers');

        add_offers_single(p_amount_offers, v_shop_ids, v_product_ids, v_promo_ids);
    END;


    PROCEDURE add_locations(p_amount IN PLS_INTEGER, p_location_list IN OUT T_LOCATION_BASIC_LIST) IS
        v_location_buffer T_LOCATION_LIST := T_LOCATION_LIST();
        v_location_basic_list T_LOCATION_BASIC_LIST := T_LOCATION_BASIC_LIST();
    BEGIN
        v_location_buffer.extend(p_amount);
        v_location_basic_list.extend(p_amount);

        p_location_list := T_LOCATION_BASIC_LIST();
        p_location_list.extend(p_amount);

        add_location_batch(p_amount, v_location_buffer, v_location_basic_list);
        log_timestamp_table('Locations added', 'LOCATIONS');

        FOR i IN 1..p_amount LOOP
            p_location_list(i) := v_location_basic_list(i);
        end loop;
        log_timestamp('Locations converted');
    END;

    PROCEDURE add_customers(p_amount IN PLS_INTEGER, p_locations IN T_LOCATION_BASIC_LIST, p_data OUT t_customer_data_list) IS
        v_customer_buffer T_CUSTOMER_LIST := T_CUSTOMER_LIST();

    BEGIN
        p_data := t_customer_data_list();
        v_customer_buffer.extend(p_amount);
        p_data.extend(p_amount);

        FOR i IN 1..p_amount LOOP
                v_customer_buffer(i) := random_customer(p_locations(i));
            end loop;
        log_timestamp('Customers generated');

        FORALL i IN 1..p_amount
            INSERT INTO CUSTOMERS(EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE,
                                  TELVALIDATED, EMAILVALIDATED, LOCATIONID)
            VALUES (v_customer_buffer(i).EMAIL,
                    v_customer_buffer(i).CUSTOMERPOINTS,
                    v_customer_buffer(i).PASSWORD,
                    v_customer_buffer(i).TITLE,
                    v_customer_buffer(i).FIRSTNAME,
                    v_customer_buffer(i).LASTNAME,
                    v_customer_buffer(i).PHONENUMBER,
                    v_customer_buffer(i).BIRTHDATE,
                    v_customer_buffer(i).TELVALIDATED,
                    v_customer_buffer(i).EMAILVALIDATED,
                    v_customer_buffer(i).LOCATIONID)
            RETURNING CUSTOMERID,BIRTHDATE BULK COLLECT INTO p_data;
        log_timestamp_table('Customers Inserted', 'CUSTOMERS');
    END;

    PROCEDURE add_transactions_for_customers(p_transactions_per_customer IN PLS_INTEGER, p_customers IN PLS_INTEGER, p_customer_data IN t_customer_data_list, p_transaction_ids OUT T_INT_LIST)
    IS
        v_transaction_buffer T_TRANSACTION_LIST := T_TRANSACTION_LIST();
    BEGIN
        p_transaction_ids := T_INT_LIST();
        p_transaction_ids.extend(p_transactions_per_customer * p_customers);
        v_transaction_buffer.extend(p_transactions_per_customer * p_customers);

        FOR i IN 1..p_customers LOOP
                FOR j in 1..p_transactions_per_customer LOOP
                        v_transaction_buffer(p_transactions_per_customer * (i-1) + j) := random_transaction(p_customer_data(i).CUSTOMERID, p_customer_data(i).BIRTHDATE);
                    end loop;
            end loop;
        log_timestamp('Transactions Generated');

        FORALL i IN 1..(p_customers*p_transactions_per_customer)
            INSERT INTO TRANSACTIONS(customerid, transactiondate) VALUES (v_transaction_buffer(i).CUSTOMERID, v_transaction_buffer(i).TRANSACTIONDATE)
            RETURNING TRANSACTIONID BULK COLLECT INTO p_transaction_ids;
        log_timestamp_table('Transactions Inserted', 'TRANSACTIONS');
    end;

    PROCEDURE  add_items_for_transactions(p_items_per_transaction IN PLS_INTEGER, p_amount_of_transactions IN PLS_INTEGER, p_transaction_ids IN T_INT_LIST) IS
        v_discount_id_list T_INT_LIST := T_INT_LIST();
        v_offer_buffer T_OFFER_BASIC_LIST := T_OFFER_BASIC_LIST();
        PAB T_ITEM_LIST := T_ITEM_LIST();
    BEGIN
        PAB.extend(p_items_per_transaction * p_amount_of_transactions);


        SELECT PRODUCTID,SHOPID,STARTDATE BULK COLLECT INTO v_offer_buffer FROM OFFERS;
        SELECT DISCOUNTID BULK COLLECT INTO v_discount_id_list FROM DISCOUNTS;
        log_timestamp('Offers and discount select');


        FOR i IN 1..p_amount_of_transactions LOOP
            FOR j in 1..p_items_per_transaction LOOP
                PAB(p_items_per_transaction * (i-1) + j)
                    := random_item(p_transaction_ids(i), v_offer_buffer, v_discount_id_list);
            end loop;
        end loop;
        log_timestamp('Items Generated');


        FORALL i IN 1..(p_amount_of_transactions * p_items_per_transaction)
            INSERT INTO ITEMS(TRANSACTIONID, PRODUCTID, SHOPID, STARTDATE, DISCOUNTID, EXPIRATIONDATE, WARRANTYINFO)
            VALUES (PAB(i).TRANSACTIONID, PAB(i).PRODUCTID, PAB(i).SHOPID, PAB(i).STARTDATE, PAB(i).DISCOUNTID,
                    PAB(i).EXPIRATIONDATE, PAB(i).WARRANTYINFO);
        log_timestamp_table('Items Inserted', 'ITEMS');
    END;

    PROCEDURE ADD_S2_ALL(
        p_customers IN PLS_INTEGER,
        p_transactions_per_customer IN PLS_INTEGER,
        p_items_per_transaction IN PLS_INTEGER
    ) IS
        v_location_basic_list T_LOCATION_BASIC_LIST;
        v_customer_data_list t_customer_data_list;
        v_transaction_id_list T_INT_LIST := T_INT_LIST();
    BEGIN
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
        log_timestamp('S2 Start');

        v_transaction_id_list.extend(p_transactions_per_customer * p_customers);
        log_timestamp('Buffers generated');

        add_discounts(2000);
        log_timestamp_table('Discounts added', 'DISCOUNTS');

        add_locations(p_customers, v_location_basic_list);
        add_customers(p_customers, v_location_basic_list, v_customer_data_list);
        add_transactions_for_customers(p_transactions_per_customer, p_customers, v_customer_data_list, v_transaction_id_list);
        add_items_for_transactions(p_items_per_transaction, p_customers * p_transactions_per_customer, v_transaction_id_list);
    END;

END;



BEGIN
    PKG_S2_DELHAIZE.EMPTY_TABLES();
    PKG_S1_DELHAIZE.EMPTY_TABLES_S1();
end;

begin
    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S2_DELHAIZE COMPILE BODY';
    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S1_DELHAIZE COMPILE BODY';
    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_SAMEN_DELHAIZE COMPILE BODY';
end;



BEGIN
    PKG_SAMEN_DELHAIZE.INIT_TABLE_COUNTS();
    PKG_SAMEN_DELHAIZE.ADD_S1_ALL(30000, 30000, 30000, 500000);
    --PKG_SAMEN_DELHAIZE.BEWIJS_S1_M5(3000, 3000, 3000, 40000);
    PKG_SAMEN_DELHAIZE.ADD_S2_ALL(30,30,600);
    --PKG_SAMEN_DELHAIZE.BEWIJS_S2_M5(30, 30, 60);
end;

COMMIT;

SELECT 'S1-A  : Delhaize_shops' AS table_name, (SELECT COUNT(*) FROM DELHAIZESHOPS) AS table_count FROM DUAL UNION
SELECT 'S1-B  : Products', (SELECT COUNT(*) FROM PRODUCTS) FROM DUAL UNION
SELECT 'S1-C  : Promos', (SELECT COUNT(*) FROM PROMOS) FROM DUAL UNION
SELECT 'S1-D  : Offers', (SELECT COUNT(*) FROM OFFERS) FROM DUAL UNION
SELECT 'S2-W  : Discounts', (SELECT COUNT(*) FROM DISCOUNTS) FROM DUAL UNION
SELECT 'S2-X  : Customers', (SELECT COUNT(*) FROM CUSTOMERS) FROM DUAL UNION
SELECT 'S2-Y  : Transactions', (SELECT COUNT(*) FROM TRANSACTIONS) FROM DUAL UNION
SELECT 'S2-Z  : Items', (SELECT COUNT(*) FROM ITEMS) FROM DUAL UNION
SELECT 'S1_   : Locations', (SELECT COUNT(*) FROM LOCATIONS) FROM DUAL;

SELECT 'S1 : Offers' AS table_name  ,(SELECT BYTES/1024/1024 FROM DBA_SEGMENTS WHERE SEGMENT_NAME = 'OFFERS')   AS MB FROM DUAL UNION
SELECT 'S2 : Items'                 ,(SELECT BYTES/1024/1024 FROM DBA_SEGMENTS WHERE SEGMENT_NAME = 'ITEMS')    AS MB FROM DUAL;

SELECT * FROM OFFERS WHERE SHOPID=1538 AND PRODUCTID=2207 ORDER BY STARTDATE;
