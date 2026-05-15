# OP-TCG
This application is OP-TCG. It is a mobile application meant to track what cards the user have and the quantity possessed. Users are also able to build decks based on a card list. Users can see what cards are out there and the prices associated with the card.


## Card Properties

Each card has the following properties:
- Product ID (Unique Identifier)
- Card ID (Something like OP01-001)
- Type: Leader/Character/Event/Stage/Don
- Rarity: Common/Uncommon/Rare/Super Rare/Secret Rare/Special/Treasure Rare/Promo
- Color: Red/Green/Blue/Purple/Black/Yellow
- Set: OP01/OP02/OP03 etc
- ImageUrl: path to image file
- Price: how much the card cost (Nullable) 
- Version: EN/JP
- Cost: Card cost (Number) (Nullable) 
- Name: Card Name (String)
- Power: Card Power(Number) (Nullable) 
- Faction: Card Faction (String) (Nullable) 
- Text : Card Ability (String)  (Nullable) 
- Alt Art: Boolean to say if its a alternate art card
- Life: Number of lifes a leader has (Number) (Nullable)
- Counter: Power added when countering (Number) (Nullable)


## Collection Tracking

Users can track which cards they own and how many copies they have.

Each collection entry has the following properties:
- Collection Entry ID (Unique Identifier)
- Card (Reference to Card)
- Quantity (Number)
- Condition: Near Mint/Lightly Played/Moderately Played/Heavily Played

## Deck Building
Users can build a deck by adding cards to a deck

Each deck has the following properties:
- Deck ID (Unique Identifier)
- List<Cards> 
- Deck Title (String)
