DROP TABLE products;
DROP TABLE locations;
DROP TABLE discounts;
DROP TABLE klanten;
DROP TABLE transactions;
DROP TABLE items;

CREATE TABLE products (
                          productId INTEGER GENERATED ALWAYS AS IDENTITY,
                          productName VARCHAR2(36) NOT NULL,
                          price NUMBER NOT NULL,
                          unit VARCHAR2(8) NOT NULL,
                          quantity NUMBER NOT NULL,
                          amount NUMBER NOT NULL,
                          nutriScore VARCHAR2(1),
                          CONSTRAINT PRODUCT_PK PRIMARY KEY (productId)
);

CREATE TABLE locations (
                           locationId INTEGER GENERATED ALWAYS AS IDENTITY,
                           straat VARCHAR2(24) NOT NULL,
                           huisNr VARCHAR2(6) NOT NULL,
                           dorp VARCHAR2(24) NOT NULL,
                           land VARCHAR2(20) NOT NULL,
                           busNr VARCHAR2(6),
                           CONSTRAINT LOCATION_PK PRIMARY KEY (locationId)
);


CREATE TABLE discounts (
                           discountId INTEGER GENERATED ALWAYS AS IDENTITY,
                           discountPercentage INTEGER,
                           discountVanafAantal INTEGER NOT NULL,
                           discountIsHerhaalbaar INTEGER NOT NULL,
                           CONSTRAINT DISCOUNT_PK PRIMARY KEY (discountId)
);


CREATE TABLE klanten (
                         klantId INTEGER GENERATED ALWAYS AS IDENTITY,
                         klantEmail VARCHAR2(32) NOT NULL,
                         klantPunten INTEGER NOT NULL,
                         klantWachtwoord VARCHAR2(32) NOT NULL,
                         klantAanspreking VARCHAR2(10) NOT NULL,
                         klantVoornaam VARCHAR2(12) NOT NULL,
                         klantAchternaam VARCHAR2(20) NOT NULL,
                         klantTelefoon VARCHAR2(12),
                         klantGeboorteDatum DATE NOT NULL,
                         klantTelGevalideerd CHAR(1) NOT NULL,
                         klantEmailGevalideerd CHAR(1) NOT NULL,
                         klantLocationId INTEGER NOT NULL,
                         locationId INTEGER NOT NULL,
                         CONSTRAINT KLANT_PK PRIMARY KEY (klantId),
                         CONSTRAINT WACHTWOORD_CHARS CHECK(klantWachtwoord LIKE('^[A-Za-z0-9]{8,32}$')),
                         CONSTRAINT TEL_VALIDATED_BOOL CHECK(klantTelGevalideerd IN('Y', 'N')),
                         CONSTRAINT MAIL_VALIDATED_BOOL CHECK(klantEmailGevalideerd IN('Y', 'N'))
                         CONSTRAINT AANSPREKING CHECK(klantAanspreking IN('Mr', 'Dr', 'Mrs', 'Prof', 'ESQ', 'Messrs', 'Rev', 'Lord', 'Lady', 'Sir', 'St', 'Mme'))
);


CREATE TABLE transactions (
                              transactionId INTEGER GENERATED AS IDENTITY,
                              klantId INTEGER NOT NULL,
                              transactionDate DATE NOT NULL,
                              CONSTRAINT TRANSACTION_PK PRIMARY KEY (transactionId)
);


CREATE TABLE items (
                       itemId INTEGER GENERATED AS IDENTITY,
                       transactionId INTEGER NOT NULL,
                       productId INTEGER NOT NULL,
                       discountId INTEGER NOT NULL,
                       CONSTRAINT ITEM_PK PRIMARY KEY (itemId)
);


ALTER TABLE items ADD CONSTRAINT PRODUCTS_ITEMS_FK
    FOREIGN KEY (productId)
        REFERENCES products (productId)
        NOT DEFERRABLE;

ALTER TABLE items ADD CONSTRAINT DISCOUNTS_ITEMS_FK
    FOREIGN KEY (discountId)
        REFERENCES discounts (discountId)
        NOT DEFERRABLE;

ALTER TABLE klanten ADD CONSTRAINT LOCATIONS_KLANTEN_FK
    FOREIGN KEY (locationId)
        REFERENCES locations (locationId)
        NOT DEFERRABLE;

ALTER TABLE transactions ADD CONSTRAINT KLANTEN_TRANSACTIONS_FK
    FOREIGN KEY (klantId)
        REFERENCES klanten (klantId)
        NOT DEFERRABLE;

ALTER TABLE items ADD CONSTRAINT TRANSACTIONS_ITEMS_FK
    FOREIGN KEY (transactionId)
        REFERENCES transactions (transactionId)
        NOT DEFERRABLE;