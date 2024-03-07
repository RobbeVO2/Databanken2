Milestone 2: Modellering
---
TOP DOWN MODELERING
---
Conceptueel Model
---
    Entiteittypes + Attributen + PK
---
- DelhaizeShop (**shopId**, name, phoneNumber, facebook, locationId)
- Location (**locationId**, street, houseNo, city, postalCode, boxNr, country)
- Offer (**shopId**, **productId**, **startDate**, promoId, price, endDate)
- Product(**productId**, name, barCode, unit, description, manufacturer, nutriScore, quantity)
- Promo(**promoId**, condition, percentage, startingQuantity)
- Customer(**customerId**, email, registrationDate, name, tel, locationId, birthDate, customerPoints, password, firstName, lastName, title, isEmailValidated, isTelValidated)
- Transaction(**transactionId**, customerId, date, isPaid, shopId)
- Item(**productId**, **transactionId**, amount, discountId)
- Discount(**discountId**, name, percentage, amount)


    Domeinen - constraints
--- 
- DelhaizeShop: facebook must contain a link to a facebook page
- Promo and Discount: percentage must be between 0 and 100
- Offer: 0 < price
- Location: houseNo > 0
- Offer: startDate < endDate
- Product: nutriScore must have a value of A, B, C, D, E or null
- Product: quantity > 0
- Promo: startingQuantity > 0
- Customer: customerPoints > 0
- Customer: password must be between 8 and 128 characters long, must contain at least 1 capital letter and a number or one of following special characters: !@#$%^*&+-=[]{}|:/?_
- Customer: title must have a value of Mr, Dr, Mrs, Prof, ESQ, Messrs, Rev, Lord, Lady, Sir, St or Mme
- Item and Discount: amount > 0


    Tijd 
---
- Customer: birthDate, registrationDate 
- Transaction: date
- Offer: startDate, endDate


Logisch Model
---

    Intermediërende  entiteiten
---
- Offers: DelhhaizeShop - Product


    Logisch ERD
---

![samen.png](..%2F..%2FD2_NORMALISATIE%2FSAMEN_integratie%2Fsamen.png)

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

