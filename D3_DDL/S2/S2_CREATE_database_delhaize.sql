DROP TABLE Customers CASCADE CONSTRAINTS;
DROP TABLE Transactions CASCADE CONSTRAINTS;
DROP TABLE Items CASCADE CONSTRAINTS;
DROP TABLE Locations CASCADE CONSTRAINTS;
DROP TABLE Discounts CASCADE CONSTRAINTS;
DROP TABLE Products CASCADE CONSTRAINTS;

CREATE TABLE Products (
                          productId INTEGER GENERATED ALWAYS AS IDENTITY,
                          productName VARCHAR2(36) NOT NULL,
                          price NUMBER NOT NULL,
                          unit VARCHAR2(8) NOT NULL,
                          quantity NUMBER NOT NULL,
                          amount NUMBER NOT NULL,
                          nutriScore VARCHAR2(1),
                          CONSTRAINT PK_PRODUCTS PRIMARY KEY (productId)
);

CREATE TABLE Locations (
                           locationId INTEGER GENERATED ALWAYS AS IDENTITY,
                           street VARCHAR2(24) NOT NULL,
                           houseNo VARCHAR2(6) NOT NULL,
                           city VARCHAR2(24) NOT NULL,
                           country VARCHAR2(20) NOT NULL,
                           boxNr VARCHAR2(6),
                           CONSTRAINT PK_LOCATIONS PRIMARY KEY (locationId)
);


CREATE TABLE Discounts (
                           discountId INTEGER GENERATED ALWAYS AS IDENTITY,
                           discountPercentage INTEGER,
                           discountStartsFromQuantity INTEGER NOT NULL,
                           discountIsRepeatable CHAR(1) NOT NULL,
                           CONSTRAINT PK_DISCOUNTS PRIMARY KEY (discountId),
                           CONSTRAINT DISCOUNT_REPEATABLE_CHECK_BOOL CHECK(discountIsRepeatable IN ('Y', 'N')),
                           CONSTRAINT DISCOUNT_PERCENTAGE_CHECK_RANGE CHECK(discountPercentage BETWEEN 0 AND 100)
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
                         CONSTRAINT CUSTOMERS_PASSWORD_CHECK_LIKE CHECK(REGEXP_LIKE(password,'^[A-Za-z0-9]{8,32}$')),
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
                       discountId INTEGER,
                       CONSTRAINT PK_ITEMS PRIMARY KEY (itemId)
);


ALTER TABLE Items ADD CONSTRAINT PRODUCTS_ITEMS_FK
    FOREIGN KEY (productId)
        REFERENCES Products (productId)
        ON DELETE CASCADE
        NOT DEFERRABLE;

ALTER TABLE Items ADD CONSTRAINT DISCOUNTS_ITEMS_FK
    FOREIGN KEY (discountId)
        REFERENCES Discounts (discountId)
            ON DELETE CASCADE
            NOT DEFERRABLE;

ALTER TABLE Customers ADD CONSTRAINT LOCATIONS_CustomerEN_FK
    FOREIGN KEY (locationId)
        REFERENCES Locations (locationId)
            ON DELETE CASCADE
            NOT DEFERRABLE;

ALTER TABLE Transactions ADD CONSTRAINT CustomerEN_TRANSACTIONS_FK
    FOREIGN KEY (CustomerId)
        REFERENCES Customers (CustomerId)
            ON DELETE CASCADE
            NOT DEFERRABLE;

ALTER TABLE Items ADD CONSTRAINT TRANSACTIONS_ITEMS_FK
    FOREIGN KEY (transactionId)
        REFERENCES Transactions (transactionId)
            ON DELETE CASCADE
            NOT DEFERRABLE;