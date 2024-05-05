CREATE OR REPLACE PACKAGE BODY PKG_S2_DELHAIZE AS

-- == Delete tables with trunc == --
PROCEDURE EMPTY_TABLES
IS
BEGIN
    -- Disable Constraints
    EXECUTE IMMEDIATE 'ALTER TABLE CUSTOMERS DISABLE CONSTRAINT LOCATIONS_CUSTOMERS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE TRANSACTIONS DISABLE CONSTRAINT CUSTOMERS_TRANSACTIONS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS DISABLE CONSTRAINT DISCOUNTS_ITEMS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS DISABLE CONSTRAINT OFFERS_ITEMS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS DISABLE CONSTRAINT TRANSACTIONS_ITEMS_FK';

    -- Truncate
    EXECUTE IMMEDIATE 'TRUNCATE TABLE CUSTOMERS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE TRANSACTIONS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE ITEMS';
    EXECUTE IMMEDIATE 'TRUNCATE TABLE DISCOUNTS';

    -- Remove watermark
    EXECUTE IMMEDIATE 'ALTER TABLE CUSTOMERS MODIFY (CUSTOMERID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
    EXECUTE IMMEDIATE 'ALTER TABLE TRANSACTIONS MODIFY (TRANSACTIONID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS MODIFY (ITEMID GENERATED ALWAYS AS IDENTITY (START WITH 1))';
    EXECUTE IMMEDIATE 'ALTER TABLE DISCOUNTS MODIFY (DISCOUNTID GENERATED ALWAYS AS IDENTITY (START WITH 1))';

    -- Enable constraints
    EXECUTE IMMEDIATE 'ALTER TABLE CUSTOMERS ENABLE CONSTRAINT LOCATIONS_CUSTOMERS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE TRANSACTIONS ENABLE CONSTRAINT CUSTOMERS_TRANSACTIONS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS ENABLE CONSTRAINT DISCOUNTS_ITEMS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS ENABLE CONSTRAINT OFFERS_ITEMS_FK';
    EXECUTE IMMEDIATE 'ALTER TABLE ITEMS ENABLE CONSTRAINT TRANSACTIONS_ITEMS_FK';

    DBMS_OUTPUT.PUT_LINE('Emptied all S2 tables');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error occurred: ' || SQLERRM);
        ROLLBACK;
END EMPTY_TABLES;

-- == LOOKUP THORSTEN == --

-- Slow but generic lookup
-- ToDo: write specific, faster lookup functions where needed
FUNCTION generic_lookup(
    p_table_name IN VARCHAR,
    p_id_name IN VARCHAR,
    p_where IN VARCHAR,
    p_err_description IN VARCHAR)
    RETURN NUMBER
    IS
    v_id NUMBER;
    v_query VARCHAR(500) := 'SELECT ' || p_id_name || ' FROM ' || p_table_name || ' ' || p_where;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Generic lookup query: ' || v_query);
    EXECUTE IMMEDIATE v_query INTO v_id;
    RETURN v_id;
EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(-20003, p_err_description || ': ' || SQLERRM|| ' (row count = ' || SQL%ROWCOUNT || ')');
        RETURN NULL;
END generic_lookup;

FUNCTION lookup_transaction(
    p_email IN CUSTOMERS.EMAIL%TYPE,
    p_date IN TRANSACTIONS.TRANSACTIONDATE%TYPE
) RETURN TRANSACTIONS.TRANSACTIONID%TYPE
IS
    v_customer_id CUSTOMERS.CUSTOMERID%TYPE;
    v_transaction_id TRANSACTIONS.TRANSACTIONID%TYPE;
BEGIN
    SELECT CUSTOMERID
    INTO v_customer_id
    FROM CUSTOMERS
    WHERE EMAIL=p_email;

    SELECT TRANSACTIONID
    INTO v_transaction_id
    FROM TRANSACTIONS
    WHERE CUSTOMERID=v_customer_id AND TRANSACTIONDATE=p_date;

    RETURN v_transaction_id;
END;

FUNCTION lookup_offer (
    p_product_name IN PRODUCTS.NAME%TYPE,
    p_shop_name IN DELHAIZESHOPS.NAME%TYPE,
    p_start_date IN OFFERS.STARTDATE%TYPE
) RETURN OFFERS%rowtype
    IS
    v_offer OFFERS%rowtype;
BEGIN
    SELECT O.*
    INTO v_offer
    FROM OFFERS O
             JOIN DELHAIZESHOPS D on D.SHOPID = O.SHOPID
             JOIN PRODUCTS P ON P.PRODUCTID=O.PRODUCTID
    WHERE lower(P.NAME)=lower(p_product_name) AND lower(D.NAME)=lower(p_shop_name) AND O.STARTDATE=p_start_date;

    RETURN v_offer;
END;

FUNCTION lookup_location(
    p_city IN LOCATIONS.CITY%TYPE,
    p_street IN LOCATIONS.STREET%TYPE,
    p_house_no IN LOCATIONS.HOUSENO%TYPE)
    RETURN NUMBER
    IS
    v_where VARCHAR(400) := 'WHERE CITY=''' || p_city || ''' AND STREET=''' || p_street || ''' AND HOUSENO=' || p_house_no;
    v_err_description VARCHAR(100) := 'Location with city ' || p_city || ', street ' || p_street || ', house ' || p_house_no;
BEGIN
    RETURN generic_lookup('LOCATIONS', 'LOCATIONID', v_where, v_err_description);
END;

FUNCTION lookup_customer(
    p_email IN CUSTOMERS.EMAIL%TYPE
)
    RETURN NUMBER
    IS
    v_where VARCHAR(400) := 'WHERE EMAIL=''' || p_email || '''';
    v_err_description VARCHAR(100) := 'Customer with email ' || p_email;
BEGIN
    RETURN generic_lookup('CUSTOMERS', 'CUSTOMERID', v_where, v_err_description);
END;

FUNCTION lookup_discount(
    p_percentage DISCOUNTS.DISCOUNTPERCENTAGE%TYPE,
    p_starts_from DISCOUNTS.DISCOUNTSTARTSFROMQUANTITY%TYPE
) RETURN DISCOUNTS.DISCOUNTID%TYPE
IS
    v_discount_id DISCOUNTS.DISCOUNTID%TYPE;
BEGIN
    SELECT DISCOUNTID
    INTO v_discount_id
    FROM DISCOUNTS
    WHERE DISCOUNTPERCENTAGE=p_percentage AND DISCOUNTSTARTSFROMQUANTITY=p_starts_from;

    RETURN v_discount_id;
EXCEPTION WHEN NO_DATA_FOUND THEN RETURN NULL;
END;

PROCEDURE add_item(
    p_customer_email IN CUSTOMERS.EMAIL%TYPE,
    p_transaction_date IN TRANSACTIONS.TRANSACTIONDATE%TYPE,
    p_product_name IN PRODUCTS.NAME%TYPE,
    p_shop_name IN DELHAIZESHOPS.NAME%TYPE,
    p_offers_start_date IN OFFERS.STARTDATE%TYPE,
    p_discount_percentage IN DISCOUNTS.DISCOUNTPERCENTAGE%TYPE,
    p_discount_start_quantity IN DISCOUNTS.DISCOUNTSTARTSFROMQUANTITY%TYPE,
    p_warranty_info IN ITEMS.WARRANTYINFO%TYPE,
    p_expiration_date IN ITEMS.EXPIRATIONDATE%TYPE
)
    IS
    v_transaction_id TRANSACTIONS.TRANSACTIONID%TYPE;
    v_offer OFFERS%rowtype;
    v_discount_id DISCOUNTS.DISCOUNTID%TYPE;
BEGIN
    v_transaction_id := lookup_transaction(p_customer_email, p_transaction_date);
    v_offer := lookup_offer(p_product_name, p_shop_name, p_offers_start_date);
    v_discount_id := lookup_discount(p_discount_percentage, p_discount_start_quantity);

    INSERT INTO items (transactionId, productId, shopId, startDate, discountId, warrantyInfo, expirationDate)
    VALUES (v_transaction_id, v_offer.PRODUCTID, v_offer.SHOPID, v_offer.STARTDATE, v_discount_id, p_warranty_info, p_expiration_date);
    DBMS_OUTPUT.PUT_LINE('Adding Item');
END;

PROCEDURE add_transaction(
    p_customer_email IN CUSTOMERS.EMAIL%TYPE,
    p_transaction_date IN TRANSACTIONS.TRANSACTIONDATE%TYPE
)
    IS
    v_customer_id TRANSACTIONS.CUSTOMERID%TYPE;
BEGIN
    v_customer_id := lookup_customer(p_customer_email);
    INSERT INTO transactions (CUSTOMERID, transactionDate) VALUES(v_customer_id, p_transaction_date);
END;

PROCEDURE add_discount(
    p_percentage IN DISCOUNTS.DISCOUNTPERCENTAGE%TYPE,
    p_start_quantity IN DISCOUNTS.DISCOUNTSTARTSFROMQUANTITY%TYPE,
    p_repeatable IN DISCOUNTS.DISCOUNTISREPEATABLE%TYPE
)
IS
BEGIN
    INSERT INTO DISCOUNTS(DISCOUNTPERCENTAGE, DISCOUNTSTARTSFROMQUANTITY, DISCOUNTISREPEATABLE)
    VALUES (p_percentage, p_start_quantity, p_repeatable);
END;

PROCEDURE add_customer(
    p_email IN CUSTOMERS.EMAIL%TYPE,
    p_customer_points IN CUSTOMERS.CUSTOMERPOINTS%TYPE,
    p_password IN CUSTOMERS.PASSWORD%TYPE,
    p_title IN CUSTOMERS.TITLE%TYPE,
    p_firstname IN CUSTOMERS.FIRSTNAME%TYPE,
    p_lastname IN CUSTOMERS.LASTNAME%TYPE,
    p_phone_number IN CUSTOMERS.PHONENUMBER%TYPE,
    p_birth_date IN CUSTOMERS.BIRTHDATE%TYPE,
    p_tel_validated IN CUSTOMERS.TELVALIDATED%TYPE,
    p_email_validated IN CUSTOMERS.EMAILVALIDATED%TYPE,
    p_location_city IN LOCATIONS.CITY%TYPE,
    p_location_street IN LOCATIONS.STREET%TYPE,
    p_location_house_no IN LOCATIONS.HOUSENO%TYPE
)
    IS
    v_location_id LOCATIONS.LOCATIONID%TYPE;
BEGIN
    v_location_id := lookup_location(p_location_city, p_location_street, p_location_house_no);
    INSERT INTO CUSTOMERS (EMAIL, CUSTOMERPOINTS, PASSWORD, TITLE, FIRSTNAME, LASTNAME, PHONENUMBER, BIRTHDATE, TELVALIDATED, EMAILVALIDATED, LOCATIONID)
    VALUES (p_email, p_customer_points, p_password, p_title, p_firstname, p_lastname, p_phone_number, p_birth_date, p_tel_validated, p_email_validated, v_location_id);
END;


<<<<<<< HEAD
=======
    PROCEDURE fill_customers
    IS
    BEGIN
        add_customer('john@example.com', 100, 'Password1', 'Mr', 'John', 'Doe', '123456789',
                     TO_DATE('1990-05-15', 'YYYY-MM-DD'), 'Y', 'Y', 'USA', 'Townsville', 'Main St', '123');
        add_customer('jane@example.com', 150, 'Password2', 'Mrs', 'Jane', 'Smith', '987654321',
                     TO_DATE('1985-10-20', 'YYYY-MM-DD'), 'Y', 'Y', 'Canada', 'Villageburg', 'Maple Ave', '456');
        add_customer('bob@example.com', 75, 'Password3', 'Dr', 'Bob', 'Johnson', NULL,
                     TO_DATE('1975-08-10', 'YYYY-MM-DD'), 'N', 'Y', 'UK', 'Cityville', 'Oak St', '789');
        add_customer('alice@example.com', 200, 'Password4', 'Mrs', 'Alice', 'Williams', '555111222',
                     TO_DATE('1982-03-25', 'YYYY-MM-DD'), 'Y', 'Y', 'Australia', 'Sunnytown', 'Palm St', '321');
        add_customer('sam@example.com', 50, 'Password5', 'Mr', 'Sam', 'Brown', '333444555',
                     TO_DATE('1995-12-03', 'YYYY-MM-DD'), 'Y', 'N', 'USA', 'Forestville', 'Cedar Rd', '654');
    END;
>>>>>>> ac578f633b7295c12fef68338f3f7f10ad8274c4

PROCEDURE fill_customers
IS
BEGIN
    add_customer('john@example.com', 100, 'Password1', 'Mr', 'John', 'Doe', '123456789', TO_DATE('1990-05-15', 'YYYY-MM-DD'), 'Y', 'Y', 'Townsville', 'Main St', 123);
    add_customer('jane@example.com', 150, 'Password2', 'Mrs', 'Jane', 'Smith', '987654321', TO_DATE('1985-10-20', 'YYYY-MM-DD'), 'Y', 'Y','Villageburg', 'Maple Ave', 456);
    add_customer('bob@example.com', 75, 'Password3', 'Dr', 'Bob', 'Johnson', NULL, TO_DATE('1975-08-10', 'YYYY-MM-DD'), 'N', 'Y','Cityville', 'Oak St', 789);
    add_customer('alice@example.com', 200, 'Password4', 'Mrs', 'Alice', 'Williams', '555111222', TO_DATE('1982-03-25', 'YYYY-MM-DD'), 'Y', 'Y', 'Sunnytown', 'Palm St', 321);
    add_customer('sam@example.com', 50, 'Password5', 'Mr', 'Sam', 'Brown', '333444555', TO_DATE('1995-12-03', 'YYYY-MM-DD'), 'Y', 'N','Forestville', 'Cedar Rd', 654);
END;

PROCEDURE fill_transactions
IS
BEGIN
    add_transaction('john@example.com', TO_DATE('2024-03-01', 'YYYY-MM-DD'));
    add_transaction('jane@example.com', TO_DATE('2024-03-02', 'YYYY-MM-DD'));
    add_transaction('bob@example.com', TO_DATE('2024-03-03', 'YYYY-MM-DD'));
    add_transaction('alice@example.com', TO_DATE('2024-03-04', 'YYYY-MM-DD'));
    add_transaction('sam@example.com', TO_DATE('2024-03-05', 'YYYY-MM-DD'));
END;

PROCEDURE fill_discounts
IS
BEGIN
    add_discount(100, 3, 'Y');
    add_discount(75, 4, 'N');
    add_discount(30, 2, 'Y');
    add_discount(20, 2, 'Y');
    add_discount(50, 3, 'N');
END;

PROCEDURE fill_items
    IS
BEGIN
    add_item('john@example.com', TO_DATE('2024-03-01', 'YYYY-MM-DD'), 'jonagold apple', 'SHOP & GO DELHAIZE EU PARLIAMENT', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 100, 3, 'No warranty available', TO_DATE('2024-04-25', 'YYYY-MM-DD'));
    add_item('john@example.com', TO_DATE('2024-03-01', 'YYYY-MM-DD'), 'Fyffes Banana', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 75, 4, '5 days full warranty', TO_DATE('2024-04-23', 'YYYY-MM-DD'));
    add_item('john@example.com', TO_DATE('2024-03-01', 'YYYY-MM-DD'), 'pink lady Apple', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 100, 3, '7 days full warranty', TO_DATE('2024-04-19', 'YYYY-MM-DD'));
    add_item('jane@example.com', TO_DATE('2024-03-02', 'YYYY-MM-DD'), 'pink lady Apple', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 75, 4, '7 days full warranty', TO_DATE('2024-04-21', 'YYYY-MM-DD'));
    add_item('jane@example.com', TO_DATE('2024-03-02', 'YYYY-MM-DD'), 'Actimel Milk', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 30, 2, 'No warranty available', TO_DATE('2024-05-03', 'YYYY-MM-DD'));
    add_item('jane@example.com', TO_DATE('2024-03-02', 'YYYY-MM-DD'), 'Actimel Milk', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 50, 3, 'No-fault warranty protection for accidental damage', TO_DATE('2024-04-23', 'YYYY-MM-DD'));
    add_item('bob@example.com', TO_DATE('2024-03-03', 'YYYY-MM-DD'), 'Chicken Breast', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 100, 3, 'No warranty available', TO_DATE('2024-04-24', 'YYYY-MM-DD'));
    add_item('bob@example.com', TO_DATE('2024-03-03', 'YYYY-MM-DD'), 'Chicken Breast', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 50, 3, 'Warranty extends to original purchaser only', TO_DATE('2024-04-25', 'YYYY-MM-DD'));
    add_item('bob@example.com', TO_DATE('2024-03-03', 'YYYY-MM-DD'), 'Chicken Breast', 'Super Indo Mampang', TO_DATE('2024-03-19', 'YYYY-MM-DD'), 50, 3, 'Warranty extends to original purchaser only', TO_DATE('2024-04-28', 'YYYY-MM-DD'));

END;

PROCEDURE FILL_TABLES
    IS
BEGIN
    fill_customers();
    fill_transactions();
    fill_discounts();
    fill_items();
    DBMS_OUTPUT.PUT_LINE('Filled all S2 tables');
END FILL_TABLES;

PROCEDURE bewijs_M4_S2
IS
BEGIN
    EMPTY_TABLES();
    FILL_TABLES();
END;

END PKG_S2_DELHAIZE;

-- Check invalid
/*
 SELECT object_name, object_type
FROM DBA_OBJECTS
WHERE status = 'INVALID'
  AND owner = 'PROJECT';
 */

-- Testing
/*



DECLARE
BEGIN
    PKG_S2_DELHAIZE.EMPTY_TABLES();
    PKG_S2_DELHAIZE.FILL_TABLES();
END;


TABLE CHECKS
SELECT * FROM ITEMS;
SELECT * FROM CUSTOMERS;
SELECT * FROM DISCOUNTS;
SELECT * FROM TRANSACTIONS;

SELECT * FROM DELHAIZESHOPS;
SELECT * FROM LOCATIONS;
SELECT D.NAME, O.STARTDATE, P.NAME FROM OFFERS O
JOIN PROJECT.DELHAIZESHOPS D on D.SHOPID = O.SHOPID
JOIN PROJECT.PRODUCTS P on O.PRODUCTID=P.PRODUCTID;
SELECT * FROM PRODUCTS;
SELECT * FROM PROMOS;

 */
