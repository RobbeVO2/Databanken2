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
    - street number
    - city
    - country
- B: Product
    - productId (PK)
    - productieprijs
    - naam
    - beschrijving
    - manufacturer
- C: Promo
    - promoId (PK)
    - percentage
    - condition
    - description
- D: Offer
    - shopId, productId, promoId (PK)
    - shopId (FK)
    - productId (FK)
    - promoId (FK)
    - prijs
    - period


S2: Onderwerp: (2 niveaus diep)
-----------------------------
- W: PaymentMethod
- X: DelhaizeShop (S1 Tabel A)
- Y: CustomerCard
- Z: Transaction

S2 Relatietypes:
-------------
- DelhaizeShop
    - has regular customers with
    - CustomerCard
- CustomerCard
    - stores
    - Transaction
- Transaction
    - is payed by
    - PaymentMethod
- Transaction
    - is for purchase of
    - Offer

S2 Attributen:
--------------
- W: PaymentMethod
    - paymentMethodId (PK)
    - name
    - description
- X: DelhaizeShop
    - shopId (PK)
    - name
- Y: CustomerCard
    - cardId (PK)
    - shopId (FK)
    - name
    - adres
    - email
- Z: Transaction
    - transactionId (PK)
    - cardId (FK)
    - paymentMethodId (FK)
    - shopId (FK1)
    - productId (FK1)
    - promoId (FK1)
    - date
    - transactionAmount

Samen: Extra Entiteittypes:
--------------

Relatietypes:
-------------

SAMEN Attributen:
--------------