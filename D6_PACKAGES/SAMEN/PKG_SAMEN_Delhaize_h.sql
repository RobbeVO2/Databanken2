CREATE OR REPLACE PACKAGE PKG_SAMEN_DELHAIZE AS
    -- Types
    TYPE t_string_list IS TABLE OF VARCHAR2(255);
    TYPE t_int_list IS TABLE OF PLS_INTEGER;

    TYPE t_location_basic_info IS RECORD
        (
            locationId INTEGER,
            city VARCHAR(24),
            country VARCHAR2(20)
        );

    TYPE t_offer_basic_info IS RECORD
        (
            productId INTEGER,
            shopId INTEGER,
            startDate DATE
        );

    TYPE t_location_basic_list IS TABLE OF t_location_basic_info;
    TYPE t_offer_basic_list IS TABLE OF t_offer_basic_info;

    TYPE t_product_rec IS RECORD
                                (
                                    productionPrice NUMBER(7, 2),
                                    name VARCHAR2(30),
                                    quantity INTEGER,
                                    description VARCHAR2(60),
                                    manufacturer VARCHAR2(32),
                                    nutriScore CHAR(1),
                                    measurementUnit VARCHAR2(12)
                                );

    TYPE t_discount_rec IS RECORD
                           (
                               DISCOUNTPERCENTAGE         NUMBER,
                               DISCOUNTSTARTSFROMQUANTITY NUMBER,
                               DISCOUNTISREPEATABLE       CHAR(1)
                           );
    TYPE t_location_rec IS RECORD
                            (
                                street VARCHAR2(24),
                                houseNo VARCHAR2(6),
                                city VARCHAR2(24),
                                country VARCHAR2(20),
                                boxNr VARCHAR2(6)
                            );

    TYPE t_shop_rec IS RECORD
                            (
                                locationId  INTEGER,
                                name        VARCHAR2(60),
                                phoneNumber VARCHAR2(15),
                                facebook    VARCHAR2(80)
                            );

    TYPE t_offer_rec IS RECORD
                            (
                                shopId INTEGER,
                                productId INTEGER,
                                startDate DATE,
                                promoId INTEGER,
                                special_condition VARCHAR2(100),
                                quantity INTEGER,
                                price NUMBER(8, 2),
                                endDate DATE
                            );

    TYPE t_promo_rec IS RECORD
                            (
                                condition VARCHAR2(55),
                                percentage NUMBER(5, 2),
                                startingQuantity NUMBER(1, 0)
                            );

    TYPE t_customer_rec IS RECORD
                            (
                                email VARCHAR2(32),
                                CustomerPoints INTEGER,
                                password VARCHAR2(32),
                                title VARCHAR2(10),
                                firstName VARCHAR2(12),
                                lastName VARCHAR2(20),
                                phoneNumber VARCHAR2(15),
                                birthDate DATE,
                                telValidated CHAR(1),
                                emailValidated CHAR(1),
                                locationId INTEGER
                            );


    TYPE t_transaction_rec IS RECORD
                           (
                               CustomerId INTEGER,
                               transactionDate DATE
                           );
    TYPE t_item_rec IS RECORD
                           (
                               transactionId INTEGER,
                               productId INTEGER,
                               shopId INTEGER,
                               startDate DATE,
                               discountId INTEGER,
                               expirationDate DATE,
                               warrantyInfo VARCHAR(100)
                           );


    TYPE t_product_list IS TABLE OF t_product_rec;
    TYPE t_location_list IS TABLE OF t_location_rec;
    TYPE t_discount_list IS TABLE OF t_discount_rec;
    TYPE t_shop_list IS TABLE OF t_shop_rec;
    TYPE t_offer_list IS TABLE OF t_offer_rec;
    TYPE t_promo_list IS TABLE OF t_promo_rec;
    TYPE t_customer_list IS TABLE OF t_customer_rec;
    TYPE t_transaction_list IS TABLE OF t_transaction_rec;
    TYPE t_item_list IS TABLE OF t_item_rec;

    -- Logging
    PROCEDURE init_table_counts;

    -- Random values
    FUNCTION random_integer( p_min IN PLS_INTEGER, p_max IN PLS_INTEGER) RETURN PLS_INTEGER;
    FUNCTION random_bool_char(p_percentage_true IN PLS_INTEGER) RETURN CHAR;
    FUNCTION random_bool(p_percentage_true IN PLS_INTEGER) RETURN BOOLEAN;
    FUNCTION random_double(p_min IN NUMBER, p_max IN NUMBER) RETURN NUMBER;
    FUNCTION random_string_from_list(p_string_list IN t_string_list) RETURN VARCHAR2;
    FUNCTION random_date_after(p_start_date IN DATE, p_min_days_after IN PLS_INTEGER, p_max_days_after IN PLS_INTEGER) RETURN DATE;
    FUNCTION random_capital_letter(p_last_letter CHAR DEFAULT 'Z') RETURN CHAR;
    FUNCTION random_int_from_list(p_int_list IN T_INT_LIST) RETURN PLS_INTEGER;
    FUNCTION random_date_between_years(startYear IN PLS_INTEGER, endYear IN PLS_INTEGER) RETURN DATE;

    -- Context-specific random values
    FUNCTION random_warranty RETURN VARCHAR2;
    FUNCTION random_facebook_link(p_name IN VARCHAR2) RETURN VARCHAR2;
    FUNCTION random_phone_number(p_country IN VARCHAR2) RETURN VARCHAR2;
    FUNCTION random_delhaize_name(p_town_name IN VARCHAR2) RETURN VARCHAR2;


    -- Random rows
    FUNCTION random_discount RETURN t_discount_rec;
    FUNCTION random_shop(p_location IN T_LOCATION_BASIC_INFO) RETURN T_SHOP_REC;
    FUNCTION random_location RETURN T_LOCATION_REC;
    FUNCTION random_product RETURN t_product_rec;
    FUNCTION random_promo RETURN T_PROMO_REC;
    FUNCTION random_offer(p_shop_id_list IN T_INT_LIST, p_product_id_list IN T_INT_LIST, p_promo_id_list T_INT_LIST) RETURN T_OFFER_REC;
    FUNCTION random_customer(p_location IN T_LOCATION_BASIC_INFO) RETURN T_CUSTOMER_REC;
    FUNCTION random_transaction(p_customer_id IN PLS_INTEGER, p_customer_birth_date IN DATE) RETURN T_TRANSACTION_REC;
    FUNCTION random_item(p_transaction_id IN PLS_INTEGER, p_offer_basic_list IN T_OFFER_BASIC_LIST, p_discount_list IN T_INT_LIST) RETURN T_ITEM_REC;

    -- Batch Generation Inserts
    PROCEDURE add_discount_batch(p_amount IN PLS_INTEGER, v_discount_pre_allocated_buffer IN OUT t_discount_list);

    -- Add Functions
    PROCEDURE add_discounts(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0);
    PROCEDURE add_stores(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 0);

    --PROCEDURE add_locations(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER); -- Optioneel: niet apart gebruiken

    -- Bewijzen
    PROCEDURE ADD_S1_ALL(p_amount_stores IN PLS_INTEGER, p_amount_products IN PLS_INTEGER, p_amount_promos IN PLS_INTEGER, p_amount_offers IN PLS_INTEGER);
    PROCEDURE ADD_S2_ALL(p_customers IN PLS_INTEGER, p_transactions_per_customer IN PLS_INTEGER, p_items_per_transaction IN PLS_INTEGER);
    PROCEDURE bewijs_s2_m5(p_customers IN PLS_INTEGER, p_transactions_per_customer IN PLS_INTEGER, p_items_per_transaction IN PLS_INTEGER);
    PROCEDURE BEWIJS_S1_M5(p_amount_stores IN PLS_INTEGER, p_amount_products IN PLS_INTEGER, p_amount_promos IN PLS_INTEGER, p_amount_offers IN PLS_INTEGER);
END;