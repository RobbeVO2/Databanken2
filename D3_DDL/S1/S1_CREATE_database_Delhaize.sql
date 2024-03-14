DROP TABLE PROMOS CASCADE CONSTRAINTS;
DROP TABLE PRODUCTS CASCADE CONSTRAINTS;
DROP TABLE OFFERS CASCADE CONSTRAINTS;
DROP TABLE DELHAIZESHOPS CASCADE CONSTRAINTS;
DROP SEQUENCE PROMOS_PROMOID_SEQ;
DROP SEQUENCE PRODUCTS_PRODUCTID_SEQ;
DROP SEQUENCE DELHAIZESHOPS_SHOPID_SEQ;

CREATE SEQUENCE PROMOS_PROMOID_SEQ;

CREATE TABLE Promos (
                        promoId VARCHAR2(100) GENERATED ALWAYS AS IDENTITY,
                        condition VARCHAR2(100),
                        percentage NUMBER(4, 2) NOT NULL,
                        startingQuantity NUMBER NOT NULL,
                        CONSTRAINT PK_PROMOS PRIMARY KEY (promoId)
);


CREATE SEQUENCE PRODUCTS_PRODUCTID_SEQ;

CREATE TABLE Products (
                          productId NUMBER GENERATED ALWAYS AS IDENTITY,
                          productionPrice NUMBER(2) NOT NULL,
                          name VARCHAR2(100) NOT NULL,
                          quantity NUMBER NOT NULL,
                          description VARCHAR2(100),
                          manufacturer VARCHAR2(100),
                          nutriScore CHAR(1),
                          measurementUnit VARCHAR2(100) NOT NULL,
                          CONSTRAINT PRODUCTID PRIMARY KEY (productId),
                          CONSTRAINT CHECK_NUTRI_SCORE CHECK (nutriScore IN ('A', 'B', 'C', 'D', 'E'))
);
COMMENT ON COLUMN Products.productionPrice IS 'in euro''s';


CREATE SEQUENCE DELHAIZESHOPS_SHOPID_SEQ;

CREATE TABLE DelhaizeShops (
                               shopId NUMBER NOT NULL,
                               locationId NUMBER NOT NULL,
                               name VARCHAR2(100) NOT NULL,
                               phoneNumber VARCHAR2(100) NOT NULL,
                               facebook VARCHAR2(100) NOT NULL,
                               CONSTRAINT SHOPID PRIMARY KEY (shopId),
                               CONSTRAINT CHECK_FACEBOOK CHECK (facebook LIKE '.*facebook\.com.*')
);


CREATE TABLE Offers (
                        shopId NUMBER NOT NULL,
                        productId NUMBER NOT NULL,
                        startDate DATE NOT NULL,
                        promoId VARCHAR2(100) NOT NULL,
                        quantity NUMBER NOT NULL,
                        price NUMBER(2) NOT NULL,
                        endDate DATE NOT NULL,
                        CONSTRAINT OFFERID PRIMARY KEY (shopId, productId, startDate),
                        CONSTRAINT CHECK_DATES CHECK (startDate < Offers.endDate)
);

ALTER TABLE Offers ADD CONSTRAINT PROMOS_OFFERS_FK
    FOREIGN KEY (promoId)
        REFERENCES Promos (promoId)
        NOT DEFERRABLE;

ALTER TABLE Offers ADD CONSTRAINT PRODUCTS_OFFERS_FK
    FOREIGN KEY (productId)
        REFERENCES Products (productId)
        NOT DEFERRABLE;

ALTER TABLE Offers ADD CONSTRAINT DELHAIZESHOPS_OFFERS_FK
    FOREIGN KEY (shopId)
        REFERENCES DelhaizeShops (shopId)
        NOT DEFERRABLE;