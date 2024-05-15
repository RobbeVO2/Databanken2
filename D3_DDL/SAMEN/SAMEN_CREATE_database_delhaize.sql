DROP TABLE Locations CASCADE CONSTRAINTS;
DROP TABLE Products CASCADE CONSTRAINTS;
DROP TABLE Promos CASCADE CONSTRAINTS;
DROP TABLE DelhaizeShops CASCADE CONSTRAINTS;
DROP TABLE Discounts CASCADE CONSTRAINTS;
DROP TABLE Items CASCADE CONSTRAINTS;
DROP TABLE Transactions CASCADE CONSTRAINTS;
DROP TABLE Offers CASCADE CONSTRAINTS;
DROP TABLE Customers CASCADE CONSTRAINTS;


CREATE TABLE Locations (
                        locationId INTEGER GENERATED ALWAYS AS IDENTITY,
                        street VARCHAR2(24) NOT NULL,
                        houseNo VARCHAR2(6) NOT NULL,
                        city VARCHAR2(24) NOT NULL,
                        country VARCHAR2(20) NOT NULL,
                        boxNr VARCHAR2(6),
                        CONSTRAINT PK_LOCATIONS PRIMARY KEY (locationId)
);


CREATE TABLE Products (
                        productId INTEGER GENERATED ALWAYS AS IDENTITY,
                        productionPrice NUMBER(7, 2) NOT NULL,
                        name VARCHAR2(30) NOT NULL,
                        quantity INTEGER NOT NULL,
                        description VARCHAR2(60),
                        manufacturer VARCHAR2(32),
                        nutriScore CHAR(1),
                        measurementUnit VARCHAR2(12) NOT NULL,
                        CONSTRAINT PK_PRODUCTS PRIMARY KEY (productId),
                        CONSTRAINT PRODUCTS_NUTRI_SCORE_CHECK_IN CHECK (nutriScore IN ('A', 'B', 'C', 'D', 'E'))
);
COMMENT ON COLUMN Products.productionPrice IS 'in euro''s';


CREATE TABLE DelhaizeShops (
                        shopId INTEGER GENERATED ALWAYS AS IDENTITY,
                        locationId INTEGER NOT NULL,
                        name VARCHAR2(60) NOT NULL,
                        phoneNumber VARCHAR2(15),
                        facebook VARCHAR2(80),
                        CONSTRAINT PK_DELHAIZE_SHOPS PRIMARY KEY (shopId),
                        CONSTRAINT DELHAIZE_SHOPS_FACEBOOK_CHECK_LIKE CHECK (REGEXP_LIKE(facebook, '.*facebook\.com.*'))
);


CREATE TABLE Promos (
                        promoId INTEGER GENERATED ALWAYS AS IDENTITY,
                        condition VARCHAR2(55),
                        percentage NUMBER(5, 2) NOT NULL,
                        startingQuantity NUMBER(1, 0) NOT NULL,
                        CONSTRAINT PK_PROMOS PRIMARY KEY (promoId)
);


CREATE TABLE Offers (
                        shopId INTEGER NOT NULL,
                        productId INTEGER NOT NULL,
                        startDate DATE NOT NULL,
                        special_condition VARCHAR2(100),
                        promoId INTEGER,
                        quantity INTEGER NOT NULL,
                        price NUMBER(8, 2) NOT NULL,
                        endDate DATE NOT NULL,
                        CONSTRAINT PK_OFFERS PRIMARY KEY (shopId, productId, startDate),
                        CONSTRAINT OFFERS_DATES_CHECK_ORDER CHECK (startDate < endDate)
);


CREATE TABLE Discounts (
                        discountId INTEGER GENERATED ALWAYS AS IDENTITY,
                        discountPercentage INTEGER,
                        discountStartsFromQuantity INTEGER NOT NULL,
                        discountIsRepeatable CHAR(1) NOT NULL,
                        CONSTRAINT PK_DISCOUNTS PRIMARY KEY (discountId),
                        CONSTRAINT DISCOUNT_REPEATABLE_BOOL CHECK(discountIsRepeatable IN ('Y', 'N')),
                        CONSTRAINT DISCOUNT_PERCENTAGE_RANGE CHECK(discountPercentage BETWEEN 0 AND 100)
);


CREATE TABLE Customers (
                        customerId INTEGER GENERATED ALWAYS AS IDENTITY,
                        email VARCHAR2(32) NOT NULL,
                        CustomerPoints INTEGER NOT NULL,
                        password VARCHAR2(32) NOT NULL,
                        title VARCHAR2(10) NOT NULL,
                        firstName VARCHAR2(12) NOT NULL,
                        lastName VARCHAR2(20) NOT NULL,
                        phoneNumber VARCHAR2(15),
                        birthDate DATE NOT NULL,
                        telValidated CHAR(1) NOT NULL,
                        emailValidated CHAR(1) NOT NULL,
                        locationId INTEGER NOT NULL,
                        CONSTRAINT PK_CUSTOMERS PRIMARY KEY (customerId),
                        CONSTRAINT CUSTOMERS_PASSWORD_CHECK_LIKE CHECK(REGEXP_LIKE(password, '^[A-Za-z0-9?!]{8,32}$')),
                        CONSTRAINT CUSTOMERS_TEL_VALIDATED_CHECK_BOOL CHECK(telValidated IN('Y', 'N')),
                        CONSTRAINT CUSTOMERS_MAIL_VALIDATED_CHECK_BOOL CHECK(emailValidated IN('Y', 'N')),
                        CONSTRAINT CUSTOMERS_TITLE_CHECK_IN CHECK(title IN ('Mr', 'Dr', 'Mrs', 'Prof', 'ESQ', 'Messrs', 'Rev', 'Lord', 'Lady', 'Sir', 'St', 'Mme'))
);

CREATE TABLE Transactions (
                        transactionId INTEGER GENERATED AS IDENTITY,
                        CustomerId INTEGER NOT NULL,
                        transactionDate DATE NOT NULL,
                        CONSTRAINT PK_TRANSACTIONS PRIMARY KEY (transactionId)
);


CREATE TABLE Items (
                        itemId INTEGER GENERATED AS IDENTITY,
                        transactionId INTEGER NOT NULL,
                        productId INTEGER NOT NULL,
                        shopId INTEGER NOT NULL,
                        startDate DATE NOT NULL,
                        discountId INTEGER,
                        expirationDate DATE,
                        warrantyInfo VARCHAR(100),
                        CONSTRAINT PK_ITEMS PRIMARY KEY (itemId)
);


-- == Foreign Keys == --

ALTER TABLE Customers       ADD CONSTRAINT LOCATIONS_CUSTOMERS_FK       FOREIGN KEY (locationId)                    REFERENCES Locations (locationId)                   ON DELETE CASCADE;

ALTER TABLE DelhaizeShops   ADD CONSTRAINT LOCATIONS_SHOPS_FK           FOREIGN KEY (locationId)                    REFERENCES Locations (locationId)                   ON DELETE CASCADE;

ALTER TABLE Items           ADD CONSTRAINT OFFERS_ITEMS_FK              FOREIGN KEY (productId, shopId, startDate)  REFERENCES Offers (productId, shopId, startDate)    ON DELETE CASCADE;
ALTER TABLE Items           ADD CONSTRAINT DISCOUNTS_ITEMS_FK           FOREIGN KEY (discountId)                    REFERENCES Discounts (discountId)                   ON DELETE CASCADE;
ALTER TABLE Items           ADD CONSTRAINT TRANSACTIONS_ITEMS_FK        FOREIGN KEY (transactionId)                 REFERENCES Transactions (transactionId)             ON DELETE CASCADE;

ALTER TABLE Offers          ADD CONSTRAINT SHOPS_OFFERS_FK              FOREIGN KEY (shopId)                        REFERENCES DelhaizeShops (shopId)                   ON DELETE CASCADE;
ALTER TABLE Offers          ADD CONSTRAINT PROMO_OFFERS_FK              FOREIGN KEY (promoId)                       REFERENCES Promos (promoId)                         ON DELETE CASCADE;
ALTER TABLE Offers          ADD CONSTRAINT PRODUCTS_OFFERS_FK           FOREIGN KEY (productId)                     REFERENCES Products (productId)                     ON DELETE CASCADE;

ALTER TABLE Transactions    ADD CONSTRAINT CUSTOMERS_TRANSACTIONS_FK    FOREIGN KEY (customerId)                    REFERENCES Customers (customerId)                   ON DELETE CASCADE;


