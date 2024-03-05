**Team:** INF202_1_TDR_robbe_thorsten

- **Name:** Robbe Van Osselaer (S1)
- **Studentnr:** 0161547-42
- **Class:** INF202B


- **Name:** Thorsten Dobbelaere (S2)
- **Studentnr:** 0161847-51
- **Class:** INF202B

**Year:** 2023-2024


S1: Onderwerp: (veel op veel)
------------------------------------
- A: DelhaizeShop
- B: Product
- C: Promo
- D: Offer



S1 Relatietypes:
-------------
- DelhaizeShop
    - offers
    - Offer
-  Product
    - has as offers
    - Offer
-  Promo
    - is valid for
    - Offer

S1 Attributen:
-----------
- A: DelhaizeShop
    - shopId (PK)
    - name
    - street
    - houseNo
    - city
    - country
- B: Product
    - productId (PK)
    - productionPrice
    - name
    - Unit /*weight/volume/etc.*/
    - description
    - manufacturer
    - nutri-score
- C: Promo
    - promoId (PK)
    - percentage
    - isRepeatable
    - startingQuantity
    - condition
    - description
- D: Offer
    - shopId, productId, promoId (PK)
    - shopId (FK)
    - productId (FK)
    - promoId (FK)
    - amount
    - price
    - period


S2: Onderwerp: (2 niveaus diep)
-----------------------------
- W: Discount
- X: Customer
- Y: Transaction
- Z: Item

S2 Relatietypes:
-------------
- Customer
    - has transactions
    - Transaction
- Transaction
    - consists of
    - Item
- Item
  - has discount
  - Discount
- Item
    - has product
    - Product

S2 Attributen:
--------------
- W: discount
    - discountId (PK)
    - name
    - percentage (nullable)
    - amount (nullable) /*only one can have a value (the other is null)*/
- X: Customer
  - customerId (PK)
  - name
  - address
  - email
  - tel
  - city
  - street
  - streetno
  - zipcode
  - registrationDate
- Y: Transaction
    - transactionId (PK)
    - customerId (FK)
    - statusCode
    - transactionDate
- Z: Item
  - productId (PFK)
  - transactionId (PFK)
  - discountId (FK)
  - promoId (FK)
  - amount

Samen: Extra Entiteittypes:
--------------
S1: 
table that links to B table:
- MeasurementUnit /*g, mg, kg, lb, l, ml, gal, oz*/

table that links to D table:
- Period

S2: 
Linked to Transaction:
- PaymentStatus /*credit, debit, pending*/

Linked to Item:

- Promo
  - promoId (PK)
  - startDate
  - endDate
  - description

- Discount
  - discountId (PK)
  - name
  - percentage
  - amount


Relatietypes:
-------------
- Transaction
  - has status
  - PaymentStatus
- Product
  - is measured by
  - MeasurementUnit
- Offer
  - is available in
  - Period
- Item
  - is bought using promo
  - Promo

SAMEN Attributen:
--------------
- PaymentStatus
  - statusId (PK)
  - description
  - isCompleted
- MeasurementUnit
  - abbreviation (PK)
  - name
- Period
  - startDate
  - endDate