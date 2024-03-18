**Team:** INF202_1_TDR_robbe_thorsten

- **Name:** Robbe Van Osselaer (S1)
- **Studentnr:** 0161547-42
- **Class:** INF202B


- **Name:** Thorsten Dobbelaere (S2)
- **Studentnr:** 0161847-51
- **Class:** INF202B

**Year:** 2023-2024

Milestone 2: Modellering
---
TOP DOWN MODELERING
---

    Entiteittypes + Attributen + PK
---
    S1
- A: DelhaizeShop (**shopId**, name, phoneNumber, facebook, locationId)
- Location (**locationId**, street, houseNo, city, postalCode, boxNr, country)
- D: Offer (**shopId**, **productId**, **startDate**, promoId, price, endDate)
- B: Product(**productId**, name, barCode, unit, description, manufacturer, nutriScore, quantity)
- C: Promo(**promoId**, condition, percentage, startingQuantity)

      S2
- X: Customer(**customerId**, email, registrationDate, name, tel, locationId, birthDate, customerPoints, password, firstName, lastName, title, isEmailValidated, isTelValidated)
- Y: Transaction(**transactionId**, customerId, date, isPaid, shopId)
- Z: Item(**productId**, **transactionId**, amount, discountId)
- W: Discount(**discountId**, name, percentage, amount)


    Domeinen - constraints
--- 
      S1
- DelhaizeShop: facebook must contain a link to a facebook page
- Offer: startDate < endDate
- Product: nutriScore must have a value of A, B, C, D, E or null

        S2
- Customer: password must be between 8 and 32 characters long, and is made up of alphabetical characters and numbers
- Customer: title must have a value of Mr, Dr, Mrs, Prof, ESQ, Messrs, Rev, Lord, Lady, Sir, St or Mme


    Tijd
---
- S1: Offer: startDate, endDate
- S2: Customer: birthDate, registrationDate
- S2: Transaction: date


Logisch Model
---

    Intermediërende  entiteiten
---
- Offers: DelhhaizeShop - Product


    Logisch ERD
---
        S1: ERD
![M1_S1.png](..%2FS1%2FM1_S1.png)

        S2: ERD
![M1_S2.png](..%2FS2%2FM1_S2.png)

informatiebehoefte + Normalisatie
---

        S1:
[Informatie_Behoeften_S1.pdf](..%2F..%2FD2_NORMALISATIE%2FS1_normalisatie%2FInformatie_Behoeften_S1.pdf)

[normalisatie_S1.ods](..%2F..%2FD2_NORMALISATIE%2FS1_normalisatie%2Fnormalisatie_S1.ods)

        S2:
[Informatie_Behoeften_S2.pdf](..%2F..%2FD2_NORMALISATIE%2FS2_normalisatie%2FInformatie_Behoeften_S2.pdf)

[S2_normalisatie.pdf](..%2F..%2FD2_NORMALISATIE%2FS2_normalisatie%2FS2_normalisatie.pdf)

        SAMEN:
[normalisatie_SAMEN_echt.xlsx](..%2F..%2FD2_NORMALISATIE%2FSAMEN_integratie%2Fnormalisatie_SAMEN_echt.xlsx)


Verschillen na Normalisatie
---
- Extra entities: Location
- Tabel Offers heeft gewijzigde samengestelde sleutel omdat promo nullable moet zijn en er maar 1 promo van een bepaald product tegelijk kan zijn
  - PK: (shopId, productId, startDate)
- Tabel DelhaizeShops heeft een directe verbinding met tabel transactions zodat er getracked kan worden welke transacties een winkel heeft afgelegd
- Tabel DelhaizeShops heeft 2 extra attributen phoneNumber en facebook voor extra informatie over de winkel zelf te beschrijven
- Tabel Products heeft een aangepaste lijst van attributen (ingekort maar vooral uitgebreid) met meer en relevantere informatie
- Tabel Promos heeft haar attribuut description ingeruild voor startingQuantity. Dit attribuut bleek nodig te zijn uit de informatiebehoeften en description was onnodig en verwarrend
- Tabel Customer heeft veel nieuwe attributen ontvangen wat nodig bleek te zijn uit de informatiebehoeften

![samen.png](..%2F..%2FD2_NORMALISATIE%2FSAMEN_integratie%2Fsamen.png)

