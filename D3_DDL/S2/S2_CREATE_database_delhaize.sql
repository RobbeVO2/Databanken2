DROP TABLE products;
DROP TABLE locations;
DROP TABLE discounts;
DROP TABLE Customeren;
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
                          CONSTRAINT PK_PRODUCTS PRIMARY KEY (productId)
);

CREATE TABLE locations (
                           locationId INTEGER GENERATED ALWAYS AS IDENTITY,
                           street VARCHAR2(24) NOT NULL,
                           houseNo VARCHAR2(6) NOT NULL,
                           city VARCHAR2(24) NOT NULL,
                           country VARCHAR2(20) NOT NULL,
                           boxNr VARCHAR2(6),
                           CONSTRAINT PK_LOCATIONS PRIMARY KEY (locationId)
);


CREATE TABLE discounts (
                           discountId INTEGER GENERATED ALWAYS AS IDENTITY,
                           discountPercentage INTEGER,
                           discountStartsFromQuantity INTEGER NOT NULL,
                           discountIsRepeatable INTEGER NOT NULL,
                           CONSTRAINT PK_DISCOUNTS PRIMARY KEY (discountId)
);


CREATE TABLE Customers (
                         CustomerId INTEGER GENERATED ALWAYS AS IDENTITY,
                         email VARCHAR2(32) NOT NULL,
                         CustomerPoints INTEGER NOT NULL,
                         password VARCHAR2(32) NOT NULL,
                         title VARCHAR2(10) NOT NULL,
                         firstName VARCHAR2(12) NOT NULL,
                         lastName VARCHAR2(20) NOT NULL,
                         phoneNumber VARCHAR2(12),
                         birthDate DATE NOT NULL,
                         telValidated CHAR(1) NOT NULL,
                         emailValidated CHAR(1) NOT NULL,
                         locationId INTEGER NOT NULL,
                         CONSTRAINT PK_CUSTOMERS PRIMARY KEY (CustomerId),
                         CONSTRAINT CUSTOMERS_PASSWORD_CHECK_LIKE CHECK(password LIKE('^[A-Za-z0-9]{8,32}$')),
                         CONSTRAINT CUSTOMERS_TEL_VALIDATED_CHECK_BOOL CHECK(telValidated IN('Y', 'N')),
                         CONSTRAINT CUSTOMERS_MAIL_VALIDATED_CHECK_BOOL CHECK(emailValidated IN('Y', 'N')),
                         CONSTRAINT CUSTOMERS_TITLE_CHECK_IN CHECK(title IN ('Mr', 'Dr', 'Mrs', 'Prof', 'ESQ', 'Messrs', 'Rev', 'Lord', 'Lady', 'Sir', 'St', 'Mme'))
);


CREATE TABLE transactions (
                              transactionId INTEGER GENERATED AS IDENTITY,
                              CustomerId INTEGER NOT NULL,
                              transactionDate DATE NOT NULL,
                              CONSTRAINT PK_TRANSACTIONS PRIMARY KEY (transactionId)
);


CREATE TABLE items (
                       itemId INTEGER GENERATED AS IDENTITY,
                       transactionId INTEGER NOT NULL,
                       productId INTEGER NOT NULL,
                       discountId INTEGER NOT NULL,
                       CONSTRAINT PK_ITEMS PRIMARY KEY (itemId)
);


ALTER TABLE items ADD CONSTRAINT PRODUCTS_ITEMS_FK
    FOREIGN KEY (productId)
        REFERENCES products (productId)
        NOT DEFERRABLE;

ALTER TABLE items ADD CONSTRAINT DISCOUNTS_ITEMS_FK
    FOREIGN KEY (discountId)
        REFERENCES discounts (discountId)
        NOT DEFERRABLE;

ALTER TABLE Customeren ADD CONSTRAINT LOCATIONS_CustomerEN_FK
    FOREIGN KEY (locationId)
        REFERENCES locations (locationId)
        NOT DEFERRABLE;

ALTER TABLE transactions ADD CONSTRAINT CustomerEN_TRANSACTIONS_FK
    FOREIGN KEY (CustomerId)
        REFERENCES Customeren (CustomerId)
        NOT DEFERRABLE;

ALTER TABLE items ADD CONSTRAINT TRANSACTIONS_ITEMS_FK
    FOREIGN KEY (transactionId)
        REFERENCES transactions (transactionId)
        NOT DEFERRABLE;