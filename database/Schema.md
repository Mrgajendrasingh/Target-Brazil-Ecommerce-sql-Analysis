

============================================================

**Target Brazil E-commerce Database Schema**

============================================================



Database: Target



Tables:



1\. customers

2\. orders

3\. order\_items

4\. products

5\. sellers

6\. payments

7\. reviews

8\. geolocation



============================================================

Relationships

============================================================



customers.customer\_id

&#x20;       │

&#x20;       │ 1 : M

&#x20;       ▼

orders.customer\_id



orders.order\_id

&#x20;       │

&#x20;       │ 1 : M

&#x20;       ▼

order\_items.order\_id



products.product\_id

&#x20;       │

&#x20;       │ 1 : M

&#x20;       ▼

order\_items.product\_id



sellers.seller\_id

&#x20;       │

&#x20;       │ 1 : M

&#x20;       ▼

order\_items.seller\_id



orders.order\_id

&#x20;       │

&#x20;       │ 1 : M

&#x20;       ▼

payments.order\_id



orders.order\_id

&#x20;       │

&#x20;       │ 1 : 1

&#x20;       ▼

reviews.order\_id



customers.customer\_zip\_code\_prefix

&#x20;       │

&#x20;       ▼

geolocation.geolocation\_zip\_code\_prefix



sellers.seller\_zip\_code\_prefix

&#x20;       │

&#x20;       ▼

geolocation.geolocation\_zip\_code\_prefix



============================================================



