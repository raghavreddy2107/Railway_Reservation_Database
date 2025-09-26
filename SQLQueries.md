## Explanation of SQL Queries

### Query 1: Find all trains starting from a specific station
```sql
SELECT * FROM train WHERE start_station_code = 1;
```
This query retrieves all trains that start from the station with `station_id` 1.

### Query 2: List all passengers on a specific train
```sql
SELECT passenger.name, passenger.age, passenger.gender, ticket.train_no
FROM passenger
JOIN ticket ON passenger.pnr = ticket.pnr
WHERE ticket.train_no = 18046;
```
This query lists all passengers who have a ticket for the train with train number 18046.

### Query 3: Get the fare details of a particular class in a specific train
```sql
SELECT * FROM train_fare WHERE train_no = 12230 AND class_id = '3AC';
```
This query fetches the fare details for the 3AC class in the train with train number 12230.

### Query 4: Retrieve all stations a specific train stops at
```sql
SELECT station.station_name, route.arrival_time, route.departure_time
FROM route
JOIN station ON route.station_id = station.station_id
WHERE route.train_no = 18046;
```
This query retrieves all stations at which the train with train number 18046 stops, along with the arrival and departure times.

### Query 5: Find all tickets booked by a specific user
```sql
SELECT * FROM ticket WHERE username = 'user1';
```
This query retrieves all tickets booked by the user with the username 'user1'.

### Query 6: List all payments made for a particular ticket
```sql
SELECT * FROM payment WHERE pnr = 4122543278;
```
This query lists all payments made for the ticket with PNR 4122543278.

### Query 7: Show the sequence of stations for a particular train
```sql
SELECT station.station_name, route.sequence_no
FROM route
JOIN station ON route.station_id = station.station_id
WHERE route.train_no = 12230
ORDER BY route.sequence_no;
```
This query shows the sequence of stations for the train with train number 12230, ordered by their sequence number.

### Query 8: Find the total fare collected per train

``` sql
SELECT train_no, SUM(fare) AS total_fare_collected
FROM ticket
GROUP BY train_no;
```
Gives the total fare earned for each train.

### Query 9: List all coaches for a specific train with their class type

``` sql

SELECT coach.coach_no, coach.class_id, class_info.seats_per_coach
FROM coach
JOIN class_info 
  ON coach.train_no = class_info.train_no 
 AND coach.class_id = class_info.class_id
WHERE coach.train_no = 18046;
```
Shows coach numbers, their classes, and seat capacity for train 18046.

### Query 10: Find all passengers who are in the waiting list

``` sql

SELECT passenger.pnr, passenger.name, inwaiting.waiting_no
FROM inwaiting
JOIN passenger ON inwaiting.pnr = passenger.pnr 
              AND inwaiting.name = passenger.name
ORDER BY waiting_no;
```
Lists all passengers who have a waiting ticket.

### Query 11: Get the route distance covered between origin and destination for each train

```sql

SELECT train_no, MAX(distance_from_origin) AS total_distance
FROM route
GROUP BY train_no;
```
Shows the maximum distance covered (last stop) for each train.

### Query 12: Count the number of passengers per ticket

```sql

SELECT pnr, COUNT(*) AS passenger_count
FROM passenger
GROUP BY pnr;
```
Useful to know how many people are traveling on a single ticket.

### Query 13: Show passengers and their allocated seat numbers

``` sql

SELECT booked_seat.train_no, booked_seat.seat_no, booked_seat.coach_no, passenger.name
FROM booked_seat
JOIN passenger 
  ON booked_seat.pnr = passenger.pnr 
 AND booked_seat.name = passenger.name
ORDER BY booked_seat.train_no, booked_seat.coach_no, booked_seat.seat_no;
```
Displays passengers’ assigned seats in order.

### Query 14: Find all trains between two stations (start and end)

```sql

SELECT train.train_no, train.train_name
FROM train
JOIN station AS start_s ON train.start_station_code = start_s.station_id
JOIN station AS end_s   ON train.end_station_code   = end_s.station_id
WHERE start_s.station_name = 'Thrissur'
  AND end_s.station_name = 'Kollam';
```
Gives trains starting from Thrissur and ending in Kollam.

### Query 15: Find the total seats available per train

```sql

SELECT train_no, SUM(seats_per_coach) AS total_seats
FROM class_info
GROUP BY train_no;
```
Sums up all seats for each train.