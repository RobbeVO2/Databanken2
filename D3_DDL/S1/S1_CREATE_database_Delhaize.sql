DROP TABLE PROMOS CASCADE CONSTRAINTS;
DROP TABLE PRODUCTS CASCADE CONSTRAINTS;
DROP TABLE OFFERS CASCADE CONSTRAINTS;
DROP TABLE DELHAIZESHOPS CASCADE CONSTRAINTS;


CREATE TABLE Promos (
                        promoId INTEGER GENERATED ALWAYS AS IDENTITY,
                        condition VARCHAR2(30),
                        percentage NUMBER(4, 2) NOT NULL,
                        startingQuantity NUMBER(1, 0) NOT NULL,
                        CONSTRAINT PK_PROMOS PRIMARY KEY (promoId)
);

CREATE TABLE Products (
                          productId INTEGER GENERATED ALWAYS AS IDENTITY,
                          productionPrice NUMBER(7, 2) NOT NULL,
                          name VARCHAR2(30) NOT NULL,
                          quantity INTEGER NOT NULL,
                          description VARCHAR2(60),
                          manufacturer VARCHAR2(32),
                          nutriScore CHAR(1),
                          measurementUnit VARCHAR2(8) NOT NULL,
                          CONSTRAINT PK_PRODUCTS PRIMARY KEY (productId),
                          CONSTRAINT PRODUCTS_NUTRI_SCORE_CHECK_IN CHECK (nutriScore IN ('A', 'B', 'C', 'D', 'E'))
);
COMMENT ON COLUMN Products.productionPrice IS 'in euro''s';

CREATE TABLE DelhaizeShops (
                               shopId INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
                               locationId INTEGER NOT NULL,
                               name VARCHAR2(100) NOT NULL,
                               phoneNumber VARCHAR2(100) NOT NULL,
                               facebook VARCHAR2(100) NOT NULL,
                               CONSTRAINT PK_DELHAIZE_SHOPS PRIMARY KEY (shopId),
                               CONSTRAINT DELHAIZE_SHOPS_FACEBOOK_CHECK_LIKE CHECK (facebook LIKE '.*facebook\.com.*')
);


CREATE TABLE Offers (
                        shopId INTEGER NOT NULL,
                        productId INTEGER NOT NULL,
                        startDate DATE NOT NULL,
                        promoId INTEGER NOT NULL,
                        quantity INTEGER NOT NULL,
                        price NUMBER(8, 2) NOT NULL,
                        endDate DATE NOT NULL,
                        CONSTRAINT PK_OFFERS PRIMARY KEY (shopId, productId, startDate),
                        CONSTRAINT OFFERS_DATES_CHECK_ORDER CHECK (startDate < endDate)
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