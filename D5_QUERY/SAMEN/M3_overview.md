Milestone 3: Creatie Databank en Security
---

    Identity columns
---
- Mandatory
    - A: DelhaizeShops: shopId
    - B: Products: productId
    - X: Customers: CustomerId
    - Y: Transactions: transactionId
    - Z: Items: itemId
- other:
    - C: Promos: promoId
    - W: Discounts: discountId
    - Locations: locationId

---
     Tablecounts
![count_result.png](screenshots%2Ftable_counts.png)

Queries
--- 
    S1 @query 1: Shop (A) - Location - Offer (D)
![s1_shop_location_offer.png](screenshots%2Fs1_shop_location_offer.png)

    S1 @query 2: Shop (A) - Offer (D) - Promo (C) - Product (B)
![s1_shop_offer_promo_product.png](screenshots%2Fs1_shop_offer_promo_product.png)

    S2 @query 1: Customer (X) - Location - Transaction (Y) - Item (Z)
![s2_customer_location_transaction_item.png](screenshots%2Fs2_customer_location_transaction_item.png)

    S2 @query 2: Customer (X) - Transaction (Y) - Item (Z) - Discount (W)
![s2_customer_transaction_item_discount.png](screenshots%2Fs2_customer_transaction_item_discount.png)

Bewijs Domeinen - constraints M2
--- 

    S1
- Player: zipcodes - minimum 4 characters

![S1_bewijs_zipcodes.png](screenshots%2FS1_bewijs_zipcodes.png)

- Computergame: release_date < last_updated

![S1_bewijs_computergames_date.png](screenshots%2FS1_bewijs_computergames_date.png)

    S2
- Influencer_youtubevideo duration between 1 minute and 24 hours

![S2_bewijs_video_duration.png](screenshots%2FS2_bewijs_video_duration.png)

- Videos category name must start with a capital.

![S2_bewijs_videocategorie_name.png](screenshots%2FS2_bewijs_videocategorie_name.png)


Security
---
    S1: 
- view
  ![1_view_top3.png](screenshots/S1_view_top3.png)

  S2
- view
  ![S2_view_WXYZ.png](screenshots/S2_view_WXYZ.png)

- overzicht system privileges
  ![dict_tab_privs.png](screenshots/dict_tab_privs.png)

- S1:
  ![S1_bewijs_syn_DML_DDL.png](screenshots/S1_bewijs_syn_DML_DDL.png)

- S2:
  ![S2_bewijs_insertKeyPresserved.png](screenshots/S2_bewijs_insertKeyPresserved.png)