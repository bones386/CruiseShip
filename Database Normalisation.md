# Database Normalisation

Normalisation makes the data easier to analyse in different scenarios. According to Gomstyn and Jonker (2025), database normalisation is the process of organising data into table structures. This helps in reducing the redundancy of data, avoids anomalies and improves integrity of data. There is information like Cruise Name and Passenger Name which is repeated many times in the unnormalised table, but after normalisation, the information is only stored once in one table and referenced by another table whenever necessary. If a passenger cancelled all bookings, their details are deleted entirely. But in the normalised form, deleting a line from Orders_Excursions does not affect the Passenger table, and this protects against the accidental data loss. Hardini *et al.*, (2025) state that according to experimental findings, normalisation minimises duplication by reducing database size by about 30%. Storage utilisation is enhanced when smaller and better organised tables are used, particularly in large-scale systems. Normalisation is essential for Sunderland Cruise Ships’ voyage operations as it eliminates repetition of data and optimises table structures to improve the performance.

There are many advantages of normalisation. There is an improved data consistency, and errors can be reduced while updates, insertion and deletions happen. According to Gomstyn and Jonker (2025), the advantages of normalisation include the reduction of accidental repetition of data which improves the security and quality of the data, and this helps in reducing the data storage cost. Another advantage is the avoidance of data anomalies which is the process of decomposition of larger tables into smaller tables to understand easier, and finally, the data retrieval course is faster. Data retrieval is faster as the staff for Sunderland Cruise Ships need to quickly check which passengers are booked into a specific excursion or manage waiting lists. Smaller and well-structured tables help in this aspect and the staff do not need to waste time searching through unnormalised table consisting of repeated and inconsistent data.

The disadvantages of normalisation could be slower data retrieval and performance issues. Hardini *et al.*, (2025) claim that as data is split into separate tables, the query performance becomes slower compared to the unnormalised tables because there are many tables and due to which the process of data retrieval is slow. As data retrieval is a very important function for Sunderland Cruise Ships, it would take up to six tables, and this process could slow down the response time from the staff.

## 1st Normal Form:

Repeated Data:

| **Order ID (PK)** | **Passenger ID** | **Passenger Name** | **Cabin** | **Cruise No** | **Cruise Name**   | **Total Cost** |
| ----------------- | ---------------- | ------------------ | --------- | ------------- | ----------------- | -------------- |
|                   |                  |                    |           |               |                   |                |
| O23               | P001             | Weber              | 2345      | 1012          | Baltic Highlights | 1900           |
| O32               | P005             | Elshaw             | 3777      | 2121          | Fjords            | 1450           |
| O01               | P003             | Brown              | 8124      | 1012          | Baltic Highlights | 1050           |

Non-Repeated Data:

| **Order ID (PK) (FK)** | **Excursion No. (PK)** | **Excursion**  | **Port**      | **Qty** | **Price per excursion** | **Excursion leader ID** | **Excursion Leader** |
| ---------------------- | ---------------------- | -------------- | ------------- | ------- | ----------------------- | ----------------------- | -------------------- |
| O23                    | C001                   | Little Mermaid | Copenhagen    | 5       | 200                     | E0001                   | Wermter              |
| O23                    | O002                   | Museums        | Oslo          | 2       | 150                     | E0002                   | Smith                |
| O23                    | P002                   | Palaces        | St Petersburg | 1       | 300                     | E1008                   | Jones                |
| O23                    | P003                   | Ballet         | St Petersburg | 3       | 100                     | E1008                   | Jones                |
| O32                    | B001                   | Biking         | Bergen        | 4       | 50                      | E0070                   | Malone               |
| O32                    | B111                   | Hiking         | Bergen        | 10      | 75                      | E0070                   | Malone               |
| O32                    | H002                   | Puffins        | Holden        | 5       | 100                     | E0101                   | Ham                  |
| O01                    | O002                   | Museums        | Oslo          | 3       | 150                     | E0002                   | Smith                |
| O01                    | P002                   | Palaces        | St Petersburg | 2       | 300                     | E1008                   | Jones                |

## 2nd Normal Form:

Orders

| **Order ID (PK)** | **Passenger ID (FK)** | **Cruise No (FK)** | **Total Cost** |
| ----------------- | --------------------- | ------------------ | -------------- |
| O23               | P001                  | 1012               | 1900           |
| O32               | P005                  | 2121               | 1450           |
| O01               | P003                  | 1012               | 1050           |

Passengers

| **Passenger ID (PK)** | **Passenger Name** | **Cabin** |
| --------------------- | ------------------ | --------- |
| P001                  | Weber              | 2345      |
| P005                  | Elshaw             | 3777      |
| P003                  | Brown              | 8124      |

Cruises

| **Cruise No (PK)** | **Cruise Name**   |
| ------------------ | ----------------- |
| 1012               | Baltic Highlights |
| 2121               | Fjords            |

Orders_Excursions

composite key

| **Order ID (PK) (FK)** | **Excursion No. (FK)** | **Qty** |
| ---------------------- | ---------------------- | ------- |
| O23                    | C001                   | 5       |
| O23                    | O002                   | 2       |
| O23                    | P002                   | 1       |
| O23                    | P003                   | 3       |
| O32                    | B001                   | 4       |
| O32                    | B111                   | 10      |
| O32                    | H002                   | 5       |
| O01                    | O002                   | 3       |
| O01                    | P002                   | 2       |

Excursions

| **Excursion No. (PK)** | **Excursion**  | **Port**      | **Price per excursion** | **Excursion leader ID** | **Excursion Leader** |
| ---------------------- | -------------- | ------------- | ----------------------- | ----------------------- | -------------------- |
| C001                   | Little Mermaid | Copenhagen    | 200                     | E0001                   | Wermter              |
| O002                   | Museums        | Oslo          | 150                     | E0002                   | Smith                |
| P002                   | Palaces        | St Petersburg | 300                     | E1008                   | Jones                |
| P003                   | Ballet         | St Petersburg | 100                     | E1008                   | Jones                |
| B001                   | Biking         | Bergen        | 50                      | E0070                   | Malone               |
| B111                   | Hiking         | Bergen        | 75                      | E0070                   | Malone               |
| H002                   | Puffins        | Holden        | 100                     | E0101                   | Ham                  |
| O002                   | Museums        | Oslo          | 150                     | E0002                   | Smith                |
| P002                   | Palaces        | St Petersburg | 300                     | E1008                   | Jones                |

## 3rd Normal Form:

Orders

| **Order ID (PK)** | **Passenger ID (FK)** | **Cruise No (FK)** |
| ----------------- | --------------------- | ------------------ |
| O23               | P001                  | 1012               |
| O32               | P005                  | 2121               |
| O01               | P003                  | 1012               |

Passengers

| **Passenger ID (PK)** | **Passenger Name** | **Cabin** |
| --------------------- | ------------------ | --------- |
| P001                  | Weber              | 2345      |
| P005                  | Elshaw             | 3777      |
| P003                  | Brown              | 8124      |

Cruises

| **Cruise No (PK)** | **Cruise Name**   |
| ------------------ | ----------------- |
| 1012               | Baltic Highlights |
| 2121               | Fjords            |

Orders_Excursions

composite key

| **Order ID (PK) (FK)** | **Excursion No. (PK) (FK)** | **Qty** |
| ---------------------- | --------------------------- | ------- |
| O23                    | C001                        | 5       |
| O23                    | O002                        | 2       |
| O23                    | P002                        | 1       |
| O23                    | P003                        | 3       |
| O32                    | B001                        | 4       |
| O32                    | B111                        | 10      |
| O32                    | H002                        | 5       |
| O01                    | O002                        | 3       |
| O01                    | P002                        | 2       |

Excursions

| **Excursion No. (PK)** | **Excursion**  | **Port**      | **Excursion leader ID (FK)** | **Price per excursion** |
| ---------------------- | -------------- | ------------- | ---------------------------- | ----------------------- |
| C001                   | Little Mermaid | Copenhagen    | E0001                        | 200                     |
| O002                   | Museums        | Oslo          | E0002                        | 150                     |
| P002                   | Palaces        | St Petersburg | E1008                        | 300                     |
| P003                   | Ballet         | St Petersburg | E1008                        | 100                     |
| B001                   | Biking         | Bergen        | E0070                        | 50                      |
| B111                   | Hiking         | Bergen        | E0070                        | 75                      |
| H002                   | Puffins        | Holden        | E0101                        | 100                     |

Excursion_Leaders

| **Excursion leader ID (PK)** | **Excursion Leader** |
| ---------------------------- | -------------------- |
| E0001                        | Wermter              |
| E0002                        | Smith                |
| E1008                        | Jones                |
| E0070                        | Malone               |
| E0101                        | Ham                  |

# Entity Relationship Diagram (ERD)

![](erd..jpg)
