*# 🗄️ Data Model*



*## Overview*



*The project uses a relational data model built on the E-commerce dataset. The model combines transactional, customer, product, seller, payment, and review data to support business analysis and interactive reporting.*



*---*



*# Data Flow*



*```*

*Raw CSV Files*

&#x20;       *│*

&#x20;       *▼*

*MySQL Database*

&#x20;       *│*

&#x20;       *▼*

*Data Cleaning \& Validation*

&#x20;       *│*

&#x20;       *▼*

*SQL Views*

&#x20;       *│*

&#x20;       *▼*

*Python (EDA \& RFM)*

&#x20;       *│*

&#x20;       *▼*

*Power BI Dashboard*

*```*



*---*



*# Entity Relationships*



&#x20;*Parent Table  Child Table  Relationship*

*-----------------------------------------*

&#x20;*Customers  Orders  One-to-Many*

&#x20;*Orders  Order Items  One-to-Many*

&#x20;*Orders  Order Payments  One-to-Many*

&#x20;*Orders  Order Reviews  One-to-One*

&#x20;*Products  Order Items  One-to-Many*

&#x20;*Sellers  Order Items  One-to-Many*

&#x20;*Product Category Translation  Products  One-to-Many*



*---*



*# Primary Keys*



&#x20;*Table  Primary Key*

*----------------------*

&#x20;*Customers  customer\_id*

&#x20;*Orders  order\_id*

&#x20;*Products  product\_id*

&#x20;*Sellers  seller\_id*

&#x20;*Order Reviews  review\_id*



*---*



*# Foreign Keys*



&#x20;*Child Table  Foreign Key  References*

*---------------------------------------*

&#x20;*Orders  customer\_id  Customers*

&#x20;*Order Items  order\_id  Orders*

&#x20;*Order Items  product\_id  Products*

&#x20;*Order Items  seller\_id  Sellers*

&#x20;*Order Payments  order\_id  Orders*

&#x20;*Order Reviews  order\_id  Orders*



*---*



*# Fact Table*



*### Order Items*



*The Order Items table serves as the central fact table because it contains the transactional measures used for analysis*



*- Product Price*

*- Freight Value*

*- Quantity*

*- Seller*

*- Product*



*Most revenue and sales analyses are derived from this table.*



*---*



*# Dimension Tables*



*The project uses the following dimension tables*



*- Customers*

*- Orders*

*- Products*

*- Sellers*

*- Order Payments*

*- Order Reviews*

*- Product Category Translation*

*- Geolocation*



*These tables provide descriptive attributes for reporting and filtering.*



*---*



*# Analytical Model*



*Power BI follows a Star Schema approach*



*```*

&#x20;                *Customers*

&#x20;                    *│*

*Products ── Order Items ── Sellers*

&#x20;                    *│*

&#x20;                 *Orders*

&#x20;             *┌──────┴──────┐*

&#x20;       *Payments         Reviews*

*```*



*The Order Items table acts as the central fact table, while the remaining tables serve as dimensions for slicing and aggregating business metrics.*



*---*



*# Data Preparation*



*Before analysis*



*- Imported raw CSV files into MySQL.*

*- Performed null and duplicate checks.*

*- Standardized selected fields.*

*- Created SQL views for reporting.*

*- Used Python for exploratory analysis and RFM segmentation.*

*- Connected Power BI to the prepared data model.*



*---*



*# Reporting Layer*



*The cleaned and modeled data powers three Power BI dashboards*



*- Executive Overview*

*- Customer \& Sales Analysis*

*- Operations \& Product Performance*

