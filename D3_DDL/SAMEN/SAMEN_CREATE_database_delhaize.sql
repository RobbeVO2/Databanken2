


CREATE TABLE Locations (
                           locationId NUMBER NOT NULL,
                           street VARCHAR2(100) NOT NULL,
                           houseNo NUMBER NOT NULL,
                           city VARCHAR2(100) NOT NULL,
                           postalCode VARCHAR2(100) NOT NULL,
                           boxNr VARCHAR2(100) NOT NULL,
                           country VARCHAR2(100) NOT NULL,
                           CONSTRAINT LOCATION_PK PRIMARY KEY (locationId)
);


CREATE TABLE Products (
                          productId NUMBER NOT NULL,
                          productName VARCHAR2(100) NOT NULL,
                          barCode VARCHAR2(100) NOT NULL,
                          productUnit VARCHAR2(100) NOT NULL,
                          productDescription VARCHAR2(100) NOT NULL,
                          manufacturer VARCHAR2(100) NOT NULL,
                          nutriScore CHAR,
                          productQuantity NUMBER NOT NULL,
                          CONSTRAINT PRODUCT_PK PRIMARY KEY (productId)
);


CREATE TABLE shops (
                       shopId NUMBER NOT NULL,
                       names VARCHAR2(100) NOT NULL,
                       phoneNumber VARCHAR2(100),
                       facebook VARCHAR2(100),
                       locationId NUMBER NOT NULL,
                       CONSTRAINT SHOP_PK PRIMARY KEY (shopId)
);


CREATE TABLE Promo (
                       promoId NUMBER GENERATED ALWAYS AS IDENTITY,
                       condition VARCHAR2(100),
                       percentage NUMBER NOT NULL,
                       startingQuantity NUMBER NOT NULL,
                       CONSTRAINT PROMO_PK PRIMARY KEY (promoId)
);


CREATE TABLE Offers (
                        shopId NUMBER NOT NULL,
                        productId NUMBER NOT NULL,
                        startDate DATE NOT NULL,
                        promoId NUMBER,
                        price NUMBER NOT NULL,
                        endDate DATE NOT NULL,
                        quantity NUMBER NOT NULL,
                        CONSTRAINT OFFER_PK PRIMARY KEY (shopId, productId, startDate)
);


CREATE TABLE Discounts (
                           discountId NUMBER NOT NULL,
                           name VARCHAR2(100) NOT NULL,
                           percentage NUMBER,
                           amount VARCHAR2(100),
                           CONSTRAINT DISCOUNTS_PK PRIMARY KEY (discountId)
);


CREATE TABLE Customers (
                           customerId NUMBER NOT NULL,
                           email VARCHAR2(100),
                           registrationDate DATE NOT NULL,
                           name VARCHAR2(100) NOT NULL,
                           tel VARCHAR2(100),
                           locationId NUMBER NOT NULL,
                           birthDate DATE NOT NULL,
                           customerPoints NUMBER NOT NULL,
                           password VARCHAR2(100) NOT NULL,
                           firstName VARCHAR2(100) NOT NULL,
                           lastName VARCHAR2(100) NOT NULL,
                           title VARCHAR2(100) NOT NULL,
                           isEmailValidated NUMBER NOT NULL,
                           isTelValidated NUMBER NOT NULL,
                           CONSTRAINT CUSTOMER_PK PRIMARY KEY (customerId)
);


CREATE TABLE Transactions (
                              transactionId NUMBER NOT NULL,
                              customerId NUMBER NOT NULL,
                              transactionDate DATE NOT NULL,
                              isPaid NUMBER NOT NULL,
                              shopId NUMBER NOT NULL,
                              CONSTRAINT TRANSACTION_PK PRIMARY KEY (transactionId)
);


CREATE TABLE Items (
                       transactionId NUMBER NOT NULL,
                       productId NUMBER NOT NULL,
                       amount NUMBER NOT NULL,
                       discountId NUMBER,
                       CONSTRAINT ITEM_PK PRIMARY KEY (transactionId, productId)
);


ALTER TABLE shops ADD CONSTRAINT LOCATIONS_SHOPS_FK
    FOREIGN KEY (locationId)
        REFERENCES Locations (locationId)
            NOT DEFERRABLE;

ALTER TABLE Customers ADD CONSTRAINT LOCATIONS_CUSTOMERS_FK
    FOREIGN KEY (locationId)
        REFERENCES Locations (locationId)
            NOT DEFERRABLE;

ALTER TABLE Offers ADD CONSTRAINT PRODUCTS_OFFERS_FK1
    FOREIGN KEY (productId)
        REFERENCES Products (productId)
            NOT DEFERRABLE;

ALTER TABLE Items ADD CONSTRAINT PRODUCTS_ITEMS_FK
    FOREIGN KEY (productId)
        REFERENCES Products (productId)
            NOT DEFERRABLE;

ALTER TABLE Offers ADD CONSTRAINT SHOPS_OFFERS_FK
    FOREIGN KEY (shopId)
        REFERENCES shops (shopId)
            NOT DEFERRABLE;

ALTER TABLE Transactions ADD CONSTRAINT SHOPS_TRANSACTIONS_FK
    FOREIGN KEY (shopId)
        REFERENCES shops (shopId)
            NOT DEFERRABLE;

ALTER TABLE Offers ADD CONSTRAINT PROMO_OFFERS_FK
    FOREIGN KEY (promoId)
        REFERENCES Promo (promoId)
            NOT DEFERRABLE;

ALTER TABLE Items ADD CONSTRAINT DISCOUNTS_ITEMS_FK
    FOREIGN KEY (discountId)
        REFERENCES Discounts (discountId)
            NOT DEFERRABLE;

ALTER TABLE Transactions ADD CONSTRAINT CUSTOMERS_TRANSACTIONS_FK
    FOREIGN KEY (customerId)
        REFERENCES Customers (customerId)
            NOT DEFERRABLE;

ALTER TABLE Items ADD CONSTRAINT TRANSACTIONS_ITEMS_FK
    FOREIGN KEY (transactionId)
        REFERENCES Transactions (transactionId)
            NOT DEFERRABLE;