BEGIN
    PKG_S2_DELHAIZE.EMPTY_TABLES();
    PKG_S1_DELHAIZE.EMPTY_TABLES_S1();
end;

COMMIT;

begin
    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S2_DELHAIZE COMPILE BODY';
    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S1_DELHAIZE COMPILE BODY';
    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_SAMEN_DELHAIZE COMPILE BODY';
end;

BEGIN
    PKG_SAMEN_DELHAIZE.INIT_TABLE_COUNTS();
    PKG_SAMEN_DELHAIZE.ADD_S1_ALL(30000, 30000, 30000, 500000);
    PKG_SAMEN_DELHAIZE.ADD_S2_ALL(30,30,600);
end;

COMMIT;

BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(
            ownname => 'PROJECT',
            tabname => 'OFFERS',
            CASCADE => TRUE
        );
    DBMS_STATS.GATHER_TABLE_STATS(
            ownname => 'PROJECT',
            tabname => 'DELHAIZESHOPS',
            CASCADE => TRUE
        );
END;

SELECT /*+ NOPARALLEL(o)*/
    d.name, ROUND(AVG(o.PRICE), 2) avg_price, ROUND(STDDEV(o.price), 2)
FROM OFFERS o
JOIN DELHAIZESHOPS D on o.SHOPID = D.SHOPID
WHERE STARTDATE <= TO_DATE('01-JAN-2001')
AND ENDDATE >= TO_DATE('01-JAN-2001')
GROUP BY d.NAME;


SELECT owner, table_name, num_rows,
       avg_row_len, sample_size,
       last_analyzed, global_stats,
       user_stats, scope
FROM all_tab_statistics
WHERE owner = 'PROJECT'
  AND table_name = 'OFFERS';




select segment_name,
       segment_type,
       sum(bytes / 1024 / 1024)         MB,
       (select COUNT(*) FROM OFFERS) as table_count
from dba_segments
where segment_name = 'OFFERS'
group by segment_name, segment_type;





DROP TABLE OFFERS CASCADE CONSTRAINTS;

CREATE TABLE OFFERS (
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
)
    PARTITION BY RANGE (endDate)
    INTERVAL (NUMTOYMINTERVAL(1, 'YEAR'))
(
    PARTITION OFFERS_2000 VALUES LESS THAN (TO_DATE('01-JAN-2001'))
        ,
    PARTITION OFFERS_2001 VALUES LESS THAN (TO_DATE('01-JAN-2002'))
        ,
    PARTITION OFFERS_2002 VALUES LESS THAN (TO_DATE('01-JAN-2003'))
        ,
    PARTITION OFFERS_2003 VALUES LESS THAN (TO_DATE('01-JAN-2004'))
        ,
    PARTITION OFFERS_2004 VALUES LESS THAN (TO_DATE('01-JAN-2005'))
        ,
    PARTITION OFFERS_2005 VALUES LESS THAN (TO_DATE('01-JAN-2006'))
        ,
    PARTITION OFFERS_2006 VALUES LESS THAN (TO_DATE('01-JAN-2007'))
        ,
    PARTITION OFFERS_2007 VALUES LESS THAN (TO_DATE('01-JAN-2008'))
        ,
    PARTITION OFFERS_2008 VALUES LESS THAN (TO_DATE('01-JAN-2009'))
        ,
    PARTITION OFFERS_2009 VALUES LESS THAN (TO_DATE('01-JAN-2010'))
        ,
    PARTITION OFFERS_2010 VALUES LESS THAN (TO_DATE('01-JAN-2011'))
        ,
    PARTITION OFFERS_2011 VALUES LESS THAN (TO_DATE('01-JAN-2012'))
        ,
    PARTITION OFFERS_2012 VALUES LESS THAN (TO_DATE('01-JAN-2013'))
        ,
    PARTITION OFFERS_2013 VALUES LESS THAN (TO_DATE('01-JAN-2014'))
        ,
    PARTITION OFFERS_2014 VALUES LESS THAN (TO_DATE('01-JAN-2015'))
        ,
    PARTITION OFFERS_2015 VALUES LESS THAN (TO_DATE('01-JAN-2016'))
        ,
    PARTITION OFFERS_2016 VALUES LESS THAN (TO_DATE('01-JAN-2017'))
        ,
    PARTITION OFFERS_2017 VALUES LESS THAN (TO_DATE('01-JAN-2018'))
        ,
    PARTITION OFFERS_2018 VALUES LESS THAN (TO_DATE('01-JAN-2019'))
        ,
    PARTITION OFFERS_2019 VALUES LESS THAN (TO_DATE('01-JAN-2020'))
        ,
    PARTITION OFFERS_2020 VALUES LESS THAN (TO_DATE('01-JAN-2021'))
       ,
    PARTITION OFFERS_2021 VALUES LESS THAN (TO_DATE('01-JAN-2022'))
        ,
    PARTITION OFFERS_2022 VALUES LESS THAN (TO_DATE('01-JAN-2023'))
);


ALTER TABLE Offers          ADD CONSTRAINT SHOPS_OFFERS_FK              FOREIGN KEY (shopId)                        REFERENCES DelhaizeShops (shopId)                   ON DELETE CASCADE;
ALTER TABLE Offers          ADD CONSTRAINT PROMO_OFFERS_FK              FOREIGN KEY (promoId)                       REFERENCES Promos (promoId)                         ON DELETE CASCADE;
ALTER TABLE Offers          ADD CONSTRAINT PRODUCTS_OFFERS_FK           FOREIGN KEY (productId)                     REFERENCES Products (productId)                     ON DELETE CASCADE;

COMMIT;

/*idk why this is null*/
/*close to 25.000 rows (1/20th of all since there are 23 partitions)
  with some towards the edges having less*/
SELECT
    partition_name,
    num_rows
FROM
    user_tab_partitions
WHERE table_name = 'YEARLY_RANGE_OFFERS_PART';


