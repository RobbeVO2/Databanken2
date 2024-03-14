DROP TABLE products;
DROP TABLE locations;
DROP TABLE discounts;
DROP TABLE products;
DROP TABLE products;


CREATE TABLE products (
                          productId NUMBER NOT NULL,
                          productName VARCHAR2(100) NOT NULL,
                          price NUMBER NOT NULL,
                          unit VARCHAR2(100) NOT NULL,
                          quantity NUMBER NOT NULL,
                          amount NUMBER NOT NULL,
                          nutriScore VARCHAR2(1),
                          CONSTRAINT PRODUCT_PK PRIMARY KEY (productId)
);

CREATE TABLE locations (
                           locationId NUMBER NOT NULL,
                           straat VARCHAR2(100) NOT NULL,
                           huisNr VARCHAR2(100) NOT NULL,
                           dorp VARCHAR2(100) NOT NULL,
                           land VARCHAR2(100) NOT NULL,
                           busNr VARCHAR2(100) NOT NULL,
                           CONSTRAINT LOCATION_PK PRIMARY KEY (locationId)
);


CREATE TABLE discounts (
                           discountId NUMBER NOT NULL,
                           discountPercentage NUMBER,
                           discountVanafAantal NUMBER NOT NULL,
                           discountIsHerhaalbaar NUMBER NOT NULL,
                           CONSTRAINT DISCOUNT_PK PRIMARY KEY (discountId)
);


CREATE TABLE klanten (
                         klantId NUMBER NOT NULL,
                         klantEmail VARCHAR2(100) NOT NULL,
                         klantPunten NUMBER NOT NULL,
                         klantWachtwoord VARCHAR2(100) NOT NULL,
                         klantAanspreking VARCHAR2(100) NOT NULL,
                         klantVoornaam VARCHAR2(100) NOT NULL,
                         klantAchternaam VARCHAR2(100) NOT NULL,
                         klantTelefoon VARCHAR2(100),
                         klantGeboorteDatum DATE NOT NULL,
                         klantTelGevalideerd NUMBER NOT NULL,
                         klantEmailGevalideerd NUMBER NOT NULL,
                         klantLocationId NUMBER NOT NULL,
                         locationId NUMBER NOT NULL,
                         CONSTRAINT KLANT_PK PRIMARY KEY (klantId)
);


CREATE TABLE transactions (
                              transactionId NUMBER NOT NULL,
                              klantId NUMBER NOT NULL,
                              transactionDate DATE NOT NULL,
                              CONSTRAINT TRANSACTION_PK PRIMARY KEY (transactionId)
);


CREATE TABLE items (
                       transactionId NUMBER NOT NULL,
                       productId NUMBER NOT NULL,
                       discountId NUMBER NOT NULL,
                       CONSTRAINT ITEM_PK PRIMARY KEY (transactionId, productId)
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