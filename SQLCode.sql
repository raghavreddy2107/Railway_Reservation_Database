
/* ========  TABLE CREATION (unchanged)  ===================== */
create table station(
  station_id numeric primary key,
  station_name varchar(20),
  station_type varchar(10)
);

create table train(
  train_no numeric(5) primary key,
  train_name varchar(20),
  start_time timestamp,
  end_time timestamp,
  start_station_code numeric,
  end_station_code numeric,
  foreign key(start_station_code) references station(station_id),
  foreign key(end_station_code) references station(station_id)
);

create table route(
  route_id numeric,
  sequence_no numeric,
  train_no numeric(5),
  station_id numeric,
  arrival_time timestamp,
  departure_time timestamp,
  distance_from_origin numeric,
  foreign key(train_no) references train(train_no),
  foreign key(station_id) references station(station_id),
  primary key(route_id,sequence_no)
);

create table class_info(
  class_id varchar(3),
  train_no numeric(5),
  seats_per_coach numeric,
  foreign key(train_no) references train(train_no),
  primary key(class_id,train_no)
);

create table train_fare(
  train_no numeric(5),
  class_id varchar(3),
  fixed_charge numeric,
  distance_charge numeric,
  foreign key(class_id,train_no) references class_info(class_id,train_no),
  primary key(train_no,class_id)
);

create table coach(
  coach_no varchar(3),
  train_no numeric(5),
  class_id varchar(3),
  foreign key(class_id,train_no) references class_info(class_id,train_no),
  primary key(coach_no,train_no)
);

create table login_details(
  username varchar(15),
  name varchar(20),
  mobile_number numeric(10),
  primary key(username)
);

create table ticket(
  pnr numeric(10) primary key,
  date_of_travel date,
  boarding_station numeric,
  destination_station numeric,
  train_no numeric(5),
  fare numeric,
  username varchar(15),
  class_id varchar(3),
  foreign key(boarding_station) references station(station_id),
  foreign key(destination_station) references station(station_id),
  foreign key(username) references login_details(username),
  foreign key(train_no,class_id) references class_info(train_no,class_id)
);

create table payment(
  payment_id numeric primary key,
  pnr numeric(10),
  payment_date date,
  payment_amount numeric,
  payment_mode varchar(20),
  foreign key(pnr) references ticket(pnr)
);

create table passenger(
  pnr numeric(10),
  name varchar(20),
  age numeric,
  gender varchar(1),
  mobile_no numeric(10),
  status varchar(8),
  foreign key (pnr) references ticket(pnr),
  primary key(pnr,name)
);

create table inwaiting(
    pnr numeric(10) not null,
    name varchar(20) not null,
    waiting_no numeric(2),
    foreign key(pnr, name) references passenger(pnr, name),
    primary key(pnr,waiting_no)
);

create table booked_seat(
  train_no numeric(5),
  seat_no  numeric,
  name varchar(20) not null,
  pnr numeric(10) not null,
  coach_no varchar(3),
  foreign key(pnr,name) references passenger(pnr,name),
  foreign key(coach_no,train_no) references coach(coach_no,train_no),
  primary key(train_no,seat_no,coach_no)
);

/* ========  DATA INSERTION (Thrissur‑flavoured)  ============ */

/* STATION */
insert into station values
(1,'Thrissur','junction'),
(2,'Ernakulam','junction'),
(3,'Kollam','junction'),
(4,'Chennai','central'),
(5,'Coimbatore','junction'),
(6,'Madurai','junction');

/* TRAIN */
insert into train values
(18046,'Malabar Exp',to_timestamp('1-03-25 11:20','dd-mm-yy hh24:mi'),
                      to_timestamp('2-03-25 10:00','dd-mm-yy hh24:mi'),1,3),
(12230,'Pandian Exp',to_timestamp('1-03-25 03:20','dd-mm-yy hh24:mi'),
                     to_timestamp('2-03-25 05:00','dd-mm-yy hh24:mi'),4,6);

/* ROUTE */
insert into route values
(1,1,18046,1,to_timestamp('1-03-25 11:00','dd-mm-yy hh24:mi'),
              to_timestamp('1-03-25 11:20','dd-mm-yy hh24:mi'),0),
(1,2,18046,2,to_timestamp('1-03-25 22:00','dd-mm-yy hh24:mi'),
              to_timestamp('1-03-25 22:10','dd-mm-yy hh24:mi'),300),
(1,3,18046,3,to_timestamp('2-03-25 10:00','dd-mm-yy hh24:mi'),
              to_timestamp('2-03-25 10:20','dd-mm-yy hh24:mi'),1000),
(2,1,12230,4,to_timestamp('1-03-25 03:00','dd-mm-yy hh24:mi'),
              to_timestamp('1-03-25 03:20','dd-mm-yy hh24:mi'),0),
(2,2,12230,5,to_timestamp('1-03-25 17:00','dd-mm-yy hh24:mi'),
              to_timestamp('1-03-25 17:15','dd-mm-yy hh24:mi'),500),
(2,3,12230,6,to_timestamp('2-03-25 05:00','dd-mm-yy hh24:mi'),
              to_timestamp('2-03-25 05:20','dd-mm-yy hh24:mi'),1300);

/* CLASS_INFO */
insert into class_info values
('2AC',18046,5),
('3AC',18046,5),
('S',  18046,5),
('G',  18046,5),
('2AC',12230,5),
('3AC',12230,5),
('S',  12230,5);

/* TRAIN_FARE */
insert into train_fare values
(18046,'2AC',400,18),
(18046,'3AC',300,15),
(18046,'S',200,12),
(18046,'G',50,10),
(12230,'2AC',400,22),
(12230,'3AC',300,20),
(12230,'S',200,15);

/* COACH */
insert into coach values
('A1',18046,'2AC'),
('A2',18046,'2AC'),
('B1',18046,'3AC'),
('S1',18046,'S'  ),
('G1',18046,'G'  ),
('A1',12230,'2AC'),
('B1',12230,'3AC'),
('S1',12230,'S'  );

/* LOGIN_DETAILS */
insert into login_details values
('thr_user1','Hari',  9387456109),
('thr_user2','Asha',  9447765432),
('thr_user3','Manu',  9061234567),
('thr_user4','Devi',  9846123456),
('thr_user5','Raju',  9895012345),
('thr_user6','Saji',  9745123456),
('thr_user7','Mini',  8086123456);

/* TICKET */
insert into ticket values
(5122543278,'1-03-25',1,3,18046,3600,'thr_user1','3AC'),
(5122543279,'1-03-25',1,3,18046,4400,'thr_user1','2AC'),
(5122543280,'1-03-25',2,3,18046,1660,'thr_user3','2AC'),
(5122543281,'1-03-25',1,2,18046,1120,'thr_user4','S'  ),
(5122543282,'1-03-25',1,2,18046,1750,'thr_user4','G'  ),
(5122543288,'1-03-25',1,2,18046,350 ,'thr_user2','G'  ),
(5122543283,'1-03-25',4,6,12230,5800,'thr_user2','3AC'),
(5122543284,'1-03-25',4,5,12230,3000,'thr_user5','2AC'),
(5122543285,'1-03-25',5,6,12230,2160,'thr_user2','2AC'),
(5122543286,'1-03-25',4,6,12230,3260,'thr_user6','2AC'),
(5122543287,'1-03-25',5,6,12230,7000,'thr_user7','S'  );

/* PAYMENT */
insert into payment values
(21211,5122543278,'1-03-25',3600,'Debit'),
(21212,5122543279,'1-03-25',4400,'Debit'),
(21213,5122543280,'1-03-25',1660,'UPI' ),
(21214,5122543281,'1-03-25',1120,'Debit'),
(21215,5122543282,'1-03-25',1750,'UPI' ),
(21216,5122543283,'1-03-25',5800,'UPI' ),
(21217,5122543284,'1-03-25',3000,'Debit'),
(21218,5122543285,'1-03-25',2160,'UPI' ),
(21219,5122543286,'1-03-25',3260,'Debit'),
(21220,5122543287,'1-03-25',7000,'UPI' ),
(21221,5122543288,'1-03-25',350 ,'Debit');

/* PASSENGER */
insert into passenger values
(5122543278,'Arjun',24,'M',9447700001,'CNF'),
(5122543278,'Anu',  21,'F',9447700002,'CNF'),
(5122543279,'Mohan',65,'M',9447700003,'CNF'),
(5122543279,'Isha', 16,'F',9447700004,'CNF'),
(5122543280,'Lekha',60,'F',9447700005,'CNF'),
(5122543281,'Soman',50,'M',9447700006,'CNF'),
(5122543282,'Gopi', 22,'M',9447700007,'CNF'),
(5122543283,'Divya',29,'F',9447700008,'CNF'),
(5122543284,'Kiran',34,'M',9447700009,'CNF'),
(5122543285,'Neha', 28,'F',9447700010,'CNF'),
(5122543286,'Ravi', 60,'M',9447700011,'CNF'),
(5122543287,'Sony', 55,'F',9447700012,'CNF'),
(5122543288,'Vivek',40,'M',9447700013,'CNF');

/* INWAITING */
insert into inwaiting values
(5122543278,'Arjun',1),
(5122543279,'Mohan',1),
(5122543282,'Gopi', 1),
(5122543283,'Divya',1);

/* BOOKED_SEAT */
insert into booked_seat values
(18046,1,'Arjun',5122543278,'A1'),
(18046,1,'Anu',  5122543278,'A2'),
(18046,2,'Mohan',5122543279,'A1'),
(18046,2,'Isha', 5122543279,'A2'),
(18046,3,'Lekha',5122543280,'A1'),
(18046,4,'Soman',5122543281,'S1'),
(18046,5,'Gopi', 5122543282,'G1'),
(12230,1,'Divya',5122543283,'B1'),
(12230,2,'Kiran',5122543284,'A1'),
(12230,3,'Neha', 5122543285,'A1'),
(12230,4,'Ravi', 5122543286,'A1'),
(12230,5,'Sony', 5122543287,'S1'),
(18046,6,'Vivek',5122543288,'G1');
