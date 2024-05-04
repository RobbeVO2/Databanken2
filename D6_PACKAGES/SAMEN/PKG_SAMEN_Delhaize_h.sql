CREATE OR REPLACE PACKAGE PKG_SAMEN_DELHAIZE AS
    -- Types
    TYPE t_string_list IS TABLE OF VARCHAR2(255);
    TYPE t_int_list IS TABLE OF PLS_INTEGER;

    TYPE t_location_basic_info IS RECORD
        (
            locationId INTEGER,
            city VARCHAR(24)
        );

    TYPE t_location_basic_list IS TABLE OF t_location_basic_info;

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

    TYPE t_shop_rec IS RECORD (
                                  locationId INTEGER,
                                  name VARCHAR2(60),
                                  phoneNumber VARCHAR2(15),
                                  facebook VARCHAR2(80)
                              );

    TYPE t_location_list IS TABLE OF t_location_rec;
    TYPE t_discount_list IS TABLE OF t_discount_rec;
    TYPE t_shop_list IS TABLE OF t_shop_rec;

    -- Random values
    FUNCTION random_integer( p_min IN PLS_INTEGER, p_max IN PLS_INTEGER) RETURN PLS_INTEGER;
    FUNCTION random_bool_char(p_percentage_true IN PLS_INTEGER) RETURN CHAR;
    FUNCTION random_bool(p_percentage_true IN PLS_INTEGER) RETURN BOOLEAN;
    FUNCTION random_double(p_min IN NUMBER, p_max IN NUMBER) RETURN NUMBER;
    FUNCTION random_string_from_list(p_string_list IN t_string_list) RETURN VARCHAR2;
    FUNCTION random_date( p_start_date IN DATE, p_period_in_days IN PLS_INTEGER) RETURN DATE;
    FUNCTION random_capital_letter(p_last_letter CHAR DEFAULT 'Z') RETURN CHAR;

    -- Context-specific random values
    FUNCTION random_warranty RETURN VARCHAR2;
    FUNCTION random_facebook_link(p_name IN VARCHAR2) RETURN VARCHAR2;
    FUNCTION random_phone_number RETURN VARCHAR2;
    FUNCTION random_delhaize_name(p_town_name IN VARCHAR2) RETURN VARCHAR2;

    -- Random rows
    FUNCTION random_discount RETURN t_discount_rec;
    FUNCTION random_shop(p_location IN T_LOCATION_BASIC_INFO) RETURN T_SHOP_REC;
    FUNCTION random_location RETURN T_LOCATION_REC;

    -- Batch Generation Inserts
    PROCEDURE add_discount_batch(p_amount IN PLS_INTEGER, v_discount_pre_allocated_buffer IN OUT t_discount_list, v_discount_id_buffer IN OUT T_INT_LIST);

    -- Add Functions
    PROCEDURE add_discounts(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER);
    --PROCEDURE add_locations(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER); -- Optioneel: niet apart gebruiken
    PROCEDURE add_stores(p_amount IN PLS_INTEGER, p_batch_size IN PLS_INTEGER DEFAULT 100000);

END;