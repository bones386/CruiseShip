CREATE DATABASE CRUISE_SHIP;

USE CRUISE_SHIP;

CREATE TABLE PASSENGER(
    PASSENGER_ID VARCHAR(50) PRIMARY KEY NOT NULL,
    PASSENGER_NAME VARCHAR (250) NOT NULL,
    CABIN INT NOT NULL
);

CREATE TABLE CRUISE (
    CRUISE_NO  INT PRIMARY KEY NOT NULL,
    CRUISE_NAME VARCHAR(250) NOT NULL
);

CREATE TABLE ORDERS(
    ORDER_ID VARCHAR(10) PRIMARY KEY NOT NULL,
    PASSENGER_ID VARCHAR(50) NOT NULL,
    FOREIGN KEY (PASSENGER_ID) REFERENCES PASSENGER(PASSENGER_ID),
    CRUISE_NO INT NOT NULL,
    FOREIGN KEY (CRUISE_NO) REFERENCES CRUISE (CRUISE_NO)
);

CREATE TABLE EXCURSION_LEADER(
    EXCURSION_LEADER_ID VARCHAR(30) PRIMARY KEY NOT NULL,
    EXCURSION_LEADER VARCHAR(250)
);


CREATE TABLE EXCURSION (
    EXCURSION_NO VARCHAR (10) PRIMARY KEY NOT NULL,
    EXCURSION VARCHAR (250) NOT NULL,
    PORT VARCHAR(250) NOT NULL,
    EXCURSION_LEADER_ID VARCHAR(30) NOT NULL,
    FOREIGN KEY (EXCURSION_LEADER_ID) REFERENCES EXCURSION_LEADER (EXCURSION_LEADER_ID),
    PRICE_PER_EXCURSION INT NOT NULL
);

CREATE TABLE ORDER_EXCURSION(
    ORDER_ID VARCHAR(10) NOT NULL,
    FOREIGN KEY (ORDER_ID) REFERENCES ORDERS (ORDER_ID),
    EXCURSION_NO VARCHAR (10) NOT NULL,
    FOREIGN KEY (EXCURSION_NO) REFERENCES EXCURSION (EXCURSION_NO),
    QTY INT NOT NULL,
    CONSTRAINT pk_order_excursion PRIMARY KEY (ORDER_ID, EXCURSION_NO)
);

INSERT INTO PASSENGER (PASSENGER_ID, PASSENGER_NAME, CABIN)
VALUES('P001','Weber',2345),
    ('P002','Johnson',1102),
    ('P003','Brown',8124),
    ('P004','Taylor',3301),
    ('P005','Elshaw',3777),
    ('P006','Martinez',4450),
    ('P007','Thompson',2210),
    ('P008','White',5567),
    ('P009','Harris',6631),
    ('P010','Clarke',7789),
    ('P011','Evans',1234),
    ('P012','Wilson',8890),
    ('P013','Moore',3312),
    ('P014','Jackson',4421),
    ('P015','Lee',5530),
    ('P016','Walker',6643),
    ('P017','Hall',7752),
    ('P018','Allen',8861),
    ('P019','Young',1170),
    ('P020','King',2281),
    ('P021','Wright',3392),
    ('P022','Scott',4403),
    ('P023','Green',5514),
    ('P024','Baker',6625),
    ('P025','Adams',7736),
    ('P026','Nelson',8847),
    ('P027','Carter',1158),
    ('P028','Mitchell',2269),
    ('P029','Perez',3370),
    ('P030','Roberts',4481),
    ('P031','Turner',5592),
    ('P032','Phillips',6603),
    ('P033','Campbell',7714),
    ('P034','Parker',8825),
    ('P035','Edwards',1136),
    ('P036','Collins',2247),
    ('P037','Stewart',3358),
    ('P038','Morris',4469),
    ('P039','Rogers',5570),
    ('P040','Reed',6681),
    ('P041','Cook',7792),
    ('P042','Morgan',8803),
    ('P043','Bell',1114),
    ('P044','Murphy',2225),
    ('P045','Bailey',3336),
    ('P046','Rivera',4447),
    ('P047','Cooper',5558),
    ('P048','Richardson',6669),
    ('P049','Cox',7770),
    ('P050','Howard',8881);

INSERT INTO CRUISE (CRUISE_NO, CRUISE_NAME)
VALUES (1012,'Baltic Highlights'),
    (2121,'Fjords'),
    (3030,'Mediterranean Sun'),
    (4040,'Far East Discovery'),
    (5050,'North America Explorer');

INSERT INTO EXCURSION_LEADER (EXCURSION_LEADER_ID, EXCURSION_LEADER)
VALUES('E0001','Wermter'),
    ('E0002','Smith'),
    ('E0070','Malone'),
    ('E0101','Ham'),
    ('E1008','Jones'),
    ('E0200','Patel'),
    ('E0300','Nguyen'),
    ('E0400','Garcia');

INSERT INTO EXCURSION (EXCURSION_NO, EXCURSION, PORT, PRICE_PER_EXCURSION, EXCURSION_LEADER_ID)
VALUES('C001', 'Little Mermaid','Copenhagen',200,'E0001'),
    ('O002', 'Museums','Oslo',150,'E0002'),
    ('P002', 'Palaces','St Petersburg',300,'E1008'),
    ('P003', 'Ballet','St Petersburg',100, 'E1008'),
    ('B001', 'Biking','Bergen',50, 'E0070'),
    ('B111', 'Hiking','Bergen',75, 'E0070'),
    ('H002', 'Puffins','Holden',100, 'E0101'),
    ('M001', 'Colosseum Tour','Rome',250, 'E0200'),
    ('M002', 'Gondola Ride','Venice',180, 'E0200'),
    ('M003', 'Acropolis Visit','Athens',200, 'E0300'),
    ('M004', 'Sagrada Familia','Barcelona',120, 'E0300'),
    ('F001', 'Temple Tour','Tokyo',300, 'E0400'),
    ('F002', 'Street Food Walk','Hong Kong',150, 'E0400'),
    ('F003', 'River Cruise','Bangkok',100, 'E0400'),
    ('N001', 'Niagara Falls','New York',220, 'E0002'),
    ('N002', 'Jazz Tour','New Orleans',175, 'E0001');


INSERT INTO ORDERS (ORDER_ID, PASSENGER_ID, CRUISE_NO)
VALUES('O001', 'P003', 1012),
    ('O002', 'P002', 3030),
    ('O003', 'P004', 4040),
    ('O004', 'P006', 5050),
    ('O005', 'P007', 2121),
    ('O006', 'P008', 1012),
    ('O007', 'P009', 3030),
    ('O008', 'P010', 4040),
    ('O009', 'P011', 5050),
    ('O010', 'P012', 2121),
    ('O011', 'P013', 1012),
    ('O012', 'P014', 3030),
    ('O013', 'P015', 4040),
    ('O014', 'P016', 5050),
    ('O015', 'P017', 2121),
    ('O016', 'P018', 1012),
    ('O017', 'P019', 3030),
    ('O018', 'P020', 4040),
    ('O019', 'P021', 5050),
    ('O020', 'P022', 2121),
    ('O021', 'P023', 1012),
    ('O022', 'P024', 3030),
    ('O023', 'P001', 1012),
    ('O024', 'P025', 4040),
    ('O025', 'P026', 5050),
    ('O026', 'P027', 2121),
    ('O027', 'P028', 1012),
    ('O028', 'P029', 3030),
    ('O029', 'P030', 4040),
    ('O030', 'P031', 5050),
    ('O031', 'P032', 2121),
    ('O032', 'P005', 2121),
    ('O033', 'P033', 1012),
    ('O034', 'P034', 3030),
    ('O035', 'P035', 4040),
    ('O036', 'P036', 5050),
    ('O037', 'P037', 2121),
    ('O038', 'P038', 1012),
    ('O039', 'P039', 3030),
    ('O040', 'P040', 4040),
    ('O041', 'P041', 5050),
    ('O042', 'P042', 2121),
    ('O043', 'P043', 1012),
    ('O044', 'P044', 3030),
    ('O045', 'P045', 4040),
    ('O046', 'P046', 5050),
    ('O047', 'P047', 2121),
    ('O048', 'P048', 1012),
    ('O049', 'P049', 3030),
    ('O050', 'P050', 4040);

INSERT INTO ORDER_EXCURSION (ORDER_ID, EXCURSION_NO, QTY)
VALUES('O023', 'C001', 5),
    ('O023', 'O002', 2),
    ('O023', 'P002', 1),
    ('O023', 'P003', 3),
    ('O032', 'B001', 4),
    ('O032', 'B111', 10),
    ('O032', 'H002', 5),
    ('O001', 'O002', 3),
    ('O001', 'P002', 2),
-- Baltic Highlights orders (cruise 1012)
    ('O006', 'C001', 2),
    ('O006', 'O002', 1),
    ('O006', 'P003', 4),
    ('O011', 'C001', 3),
    ('O011', 'P002', 2),
    ('O016', 'O002', 5),
    ('O016', 'P003', 1),
    ('O021', 'C001', 2),
    ('O021', 'P002', 3),
    ('O021', 'P003', 2),
    ('O027', 'C001', 1),
    ('O027', 'O002', 4),
    ('O033', 'P002', 2),
    ('O033', 'P003', 3),
    ('O038', 'C001', 4),
    ('O038', 'O002', 2),
    ('O043', 'C001', 1),
    ('O043', 'P003', 5),
    ('O048', 'O002', 3),
    ('O048', 'P002', 1),
-- Fjords orders (cruise 2121)
    ('O005', 'B001', 3),
    ('O005', 'B111', 5),
    ('O010', 'B001', 2),
    ('O010', 'H002', 4),
    ('O015', 'B111', 6),
    ('O015', 'H002', 2),
    ('O020', 'B001', 1),
    ('O020', 'B111', 3),
    ('O026', 'H002', 5),
    ('O026', 'B001', 2),
    ('O031', 'B111', 4),
    ('O031', 'H002', 3),
    ('O037', 'B001', 6),
    ('O042', 'B111', 2),
    ('O042', 'H002', 1),
    ('O047', 'B001', 3),
    ('O047', 'B111', 5),
-- Mediterranean Sun orders (cruise 3030)
    ('O002', 'M001', 2),
    ('O002', 'M002', 3),
    ('O007', 'M003', 4),
    ('O007', 'M004', 2),
    ('O012', 'M001', 1),
    ('O012', 'M003', 3),
    ('O017', 'M002', 5),
    ('O017', 'M004', 2),
    ('O022', 'M001', 3),
    ('O022', 'M002', 1),
    ('O028', 'M003', 4),
    ('O034', 'M004', 2),
    ('O034', 'M001', 3),
    ('O039', 'M002', 5),
    ('O044', 'M003', 1),
    ('O049', 'M004', 4),
-- Far East Discovery orders (cruise 4040)
    ('O003', 'F001', 2),
    ('O003', 'F002', 4),
    ('O008', 'F002', 3),
    ('O008', 'F003', 5),
    ('O013', 'F001', 1),
    ('O013', 'F003', 2),
    ('O018', 'F001', 4),
    ('O018', 'F002', 2),
    ('O024', 'F002', 3),
    ('O024', 'F003', 1),
    ('O029', 'F001', 5),
    ('O035', 'F002', 2),
    ('O035', 'F003', 4),
    ('O040', 'F001', 3),
    ('O045', 'F003', 2),
    ('O050', 'F001', 1),
-- North America Explorer orders (cruise 5050)
    ('O004', 'N001', 3),
    ('O004', 'N002', 2),
    ('O009', 'N001', 4),
    ('O014', 'N002', 5),
    ('O019', 'N001', 2),
    ('O019', 'N002', 3),
    ('O025', 'N001', 1),
    ('O030', 'N002', 4),
    ('O036', 'N001', 3),
    ('O041', 'N002', 2),
    ('O046', 'N001', 5);

SELECT * FROM PASSENGER;

SELECT * FROM CRUISE;

SELECT * FROM EXCURSION_LEADER;

SELECT * FROM EXCURSION;

SELECT * FROM ORDERS;

SELECT * FROM ORDER_EXCURSION;