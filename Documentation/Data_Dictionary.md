*# 📖 Data Dictionary*



*This document describes the datasets used in the \*\*End-to-End E-commerce Analytics\*\* project. The data originates from the \*\*E-commerce Public Dataset\*\*.*



*---*



*# 1. Customers*



*\*\*File:\*\*`customers\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| customer\_id | VARCHAR | Unique identifier for each customer record |*

*| customer\_unique\_id | VARCHAR | Unique customer identifier across multiple orders |*

*| customer\_zip\_code\_prefix | INT | Customer ZIP code prefix |*

*| customer\_city | VARCHAR | Customer city |*

*| customer\_state | VARCHAR | Customer state |*



*---*



*# 2. Orders*



*\*\*File:\*\*`orders\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| order\_id | VARCHAR | Unique order identifier |*

*| customer\_id | VARCHAR | Customer who placed the order |*

*| order\_status | VARCHAR | Current order status |*

*| order\_purchase\_timestamp | DATETIME | Order purchase date and time |*

*| order\_approved\_at | DATETIME | Payment approval timestamp |*

*| order\_delivered\_carrier\_date | DATETIME | Date shipped to carrier |*

*| order\_delivered\_customer\_date | DATETIME | Delivery date |*

*| order\_estimated\_delivery\_date | DATETIME | Estimated delivery date |*



*---*



*# 3. Order Items*



*\*\*File:\*\* `order\\\_items\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| order\_id | VARCHAR | Order identifier |*

*| order\_item\_id | INT | Item sequence within an order |*

*| product\_id | VARCHAR | Product identifier |*

*| seller\_id | VARCHAR | Seller identifier |*

*| shipping\_limit\_date | DATETIME | Shipping deadline |*

*| price | DECIMAL | Product price |*

*| freight\_value | DECIMAL | Shipping cost |*



*---*



*# 4. Products*



*\*\*File:\*\* `products\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| product\_id | VARCHAR | Product identifier |*

*| product\_category\_name | VARCHAR | Product category |*

*| product\_name\_length | INT | Product name length |*

*| product\_description\_length | INT | Description length |*

*| product\_photos\_qty | INT | Number of product photos |*

*| product\_weight\_g | INT | Weight (grams) |*

*| product\_length\_cm | INT | Length (cm) |*

*| product\_height\_cm | INT | Height (cm) |*

*| product\_width\_cm | INT | Width (cm) |*



*---*



*# 5. Sellers*



*\*\*File:\*\* `sellers\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| seller\_id | VARCHAR | Seller identifier |*

*| seller\_zip\_code\_prefix | INT | Seller ZIP code |*

*| seller\_city | VARCHAR | Seller city |*

*| seller\_state | VARCHAR | Seller state |*



*---*



*# 6. Order Payments*



*\*\*File:\*\* `order\\\_payments\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| order\_id | VARCHAR | Order identifier |*

*| payment\_sequential | INT | Payment sequence |*

*| payment\_type | VARCHAR | Payment method |*

*| payment\_installments | INT | Number of installments |*

*| payment\_value | DECIMAL | Payment amount |*



*---*



*# 7. Order Reviews*



*\*\*File:\*\* `order\\\_reviews\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| review\_id | VARCHAR | Review identifier |*

*| order\_id | VARCHAR | Order identifier |*

*| review\_score | INT | Customer rating (1–5) |*

*| review\_comment\_title | VARCHAR | Review title |*

*| review\_comment\_message | TEXT | Review message |*

*| review\_creation\_date | DATETIME | Review creation date |*

*| review\_answer\_timestamp | DATETIME | Seller response date |*



*---*



*# 8. Geolocation*



*\*\*File:\*\* `geolocation\\\_dataset.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| geolocation\_zip\_code\_prefix | INT | ZIP code prefix |*

*| geolocation\_lat | DECIMAL | Latitude |*

*| geolocation\_lng | DECIMAL | Longitude |*

*| geolocation\_city | VARCHAR | City |*

*| geolocation\_state | VARCHAR | State |*



*---*



*# 9. Product Category Translation*



*\*\*File:\*\* `category\\\_name\\\_translation.csv`*



*| Column | Data Type | Description |*

*|---------|-----------|-------------|*

*| product\_category\_name | VARCHAR | Original Portuguese category |*

*| product\_category\_name\_english | VARCHAR | English translation |*



*---*



*# Entity Relationship Overview*



*The project uses a relational schema where:*



*- \*\*Customers\*\* place \*\*Orders\*\**

*- \*\*Orders\*\* contain multiple \*\*Order Items\*\**

*- \*\*Order Items\*\* reference \*\*Products\*\* and \*\*Sellers\*\**

*- \*\*Orders\*\* have associated \*\*Payments\*\* and \*\*Reviews\*\**

*- \*\*Geolocation\*\* provides regional information*

*- \*\*Product Category Translation\*\* maps Portuguese category names to English*



*```*

