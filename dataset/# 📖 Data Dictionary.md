\# 📖 **Data Dictionary**



This document describes the purpose of each table used in the project.



\---



\# 1. customers



Stores customer demographic and location information.



| Column | Description |

|---------|-------------|

| customer\_id | Unique customer identifier |

| customer\_unique\_id | Unique customer across multiple orders |

| customer\_zip\_code\_prefix | ZIP code prefix |

| customer\_city | Customer city |

| customer\_state | Customer state |



\---



\# 2. orders



Stores order lifecycle information.



| Column | Description |

|---------|-------------|

| order\_id | Unique order identifier |

| customer\_id | Customer who placed the order |

| order\_status | Current order status |

| order\_purchase\_timestamp | Order purchase date and time |

| order\_approved\_at | Payment approval timestamp |

| order\_delivered\_carrier\_date | Date shipped by carrier |

| order\_delivered\_customer\_date | Delivery date |

| order\_estimated\_delivery\_date | Estimated delivery date |



\---



\# 3. order\_items



Stores product-level details for each order.



| Column | Description |

|---------|-------------|

| order\_id | Order identifier |

| order\_item\_id | Item number within an order |

| product\_id | Purchased product |

| seller\_id | Seller identifier |

| shipping\_limit\_date | Shipping deadline |

| price | Product price |

| freight\_value | Shipping cost |



\---



\# 4. payments



Stores payment information.



| Column | Description |

|---------|-------------|

| order\_id | Order identifier |

| payment\_sequential | Payment sequence number |

| payment\_type | Payment method |

| payment\_installments | Number of installments |

| payment\_value | Total payment amount |



\---



\# 5. reviews



Stores customer feedback.



| Column | Description |

|---------|-------------|

| review\_id | Review identifier |

| order\_id | Order identifier |

| review\_score | Customer rating (1–5) |

| review\_comment\_title | Review title |

| review\_comment\_message | Review description |

| review\_creation\_date | Review creation date |

| review\_answer\_timestamp | Review response timestamp |



\---



\# 6. products



Stores product information.



| Column | Description |

|---------|-------------|

| product\_id | Product identifier |

| product\_category\_name | Product category |

| product\_name\_length | Product name length |

| product\_description\_length | Description length |

| product\_photos\_qty | Number of product images |

| product\_weight\_g | Product weight |

| product\_length\_cm | Product length |

| product\_height\_cm | Product height |

| product\_width\_cm | Product width |



\---



\# 7. sellers



Stores seller information.



| Column | Description |

|---------|-------------|

| seller\_id | Seller identifier |

| seller\_zip\_code\_prefix | Seller ZIP code |

| seller\_city | Seller city |

| seller\_state | Seller state |



\---



\# 8. geolocation



Stores geographical mapping information.



| Column | Description |

|---------|-------------|

| geolocation\_zip\_code\_prefix | ZIP code prefix |

| geolocation\_lat | Latitude |

| geolocation\_lng | Longitude |

| geolocation\_city | City |

| geolocation\_state | State |



\---



\## Database Relationships



\- \*\*Customers → Orders\*\* : One-to-Many

\- \*\*Orders → Order Items\*\* : One-to-Many

\- \*\*Orders → Payments\*\* : One-to-Many

\- \*\*Orders → Reviews\*\* : One-to-One

\- \*\*Products → Order Items\*\* : One-to-Many

\- \*\*Sellers → Order Items\*\* : One-to-Many

\- \*\*Geolocation\*\* is linked using ZIP code prefixes for customer and seller location analysis.



