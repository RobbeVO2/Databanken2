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
- Product: nutriscore - one of 6 allowed values
- Delhaizeshop: facebook - link to a facebook page
- Offer: start_date < end_date

![s1_insert_when_constraint_broken_part1.png](screenshots%2Fs1_insert_when_constraint_broken_part1.png)

    S2
- Discount: discountIsRepeatable - supposed to simulate bool by only allowing 'y' and 'n'
- Customer: password - passes regex (length, special chars or number, capital letters)
- Customer: telValidated - supposed to simulate bool by only allowing 'y' and 'n'
- Customer: mailValidated - supposed to simulate bool by only allowing 'y' and 'n'
- Customer: one of 12 allowed values


![s2_insert_when_constraint_broken.png](screenshots%2Fs2_insert_when_constraint_broken.png)


Security
---
    S1: 
- view
  ![s1_synonym_view_result.png](screenshots%2Fs1_synonym_view_result.png)

  S2
- view
  ![s2_view.png](screenshots%2Fs2_view.png)

- overzicht system privileges
  ![s1_sys_privs.png](screenshots%2Fs1_sys_privs.png)
  ![s2_sys_privs.png](screenshots%2Fs2_sys_privs.png)

- S1:

  ![s1_product_before_update.png](screenshots%2Fs1_product_before_update.png)
  ![s1_update_products_allowed_result.png](screenshots%2Fs1_update_products_allowed_result.png)
  ![s1_alter_table_products_result.png](screenshots%2Fs1_alter_table_products_result.png)

- S2:
  ![s2_bewijs_insert_key_preserved.png](screenshots%2Fs2_bewijs_insert_key_preserved.png)