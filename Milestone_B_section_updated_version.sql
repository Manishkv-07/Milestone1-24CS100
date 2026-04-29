CREATE TABLE City (
    city_id INT PRIMARY KEY,
    name VARCHAR(100),
    state VARCHAR(100)
);

CREATE TABLE Theater (
    theater_id INT PRIMARY KEY,
    name VARCHAR(255),
    location VARCHAR(255),
    city_id INT,
    FOREIGN KEY (city_id) REFERENCES City(city_id)
);

CREATE TABLE Screen (
    screen_id INT PRIMARY KEY,
    name VARCHAR(50),
    capacity INT,
    theater_id INT,
    FOREIGN KEY (theater_id) REFERENCES Theater(theater_id)
);

CREATE TABLE Movie (
    movie_id INT PRIMARY KEY,
    title VARCHAR(255),
    genre VARCHAR(100),
    language VARCHAR(50),
    duration INT
);

CREATE TABLE Show (
    show_id INT PRIMARY KEY,
    start_time DATETIME,
    end_time DATETIME,
    price DECIMAL(10, 2),
    movie_id INT,
    screen_id INT,
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);

CREATE TABLE Seat (
    seat_id INT PRIMARY KEY,
    seat_number VARCHAR(10),
    type VARCHAR(50),
    screen_id INT,
    FOREIGN KEY (screen_id) REFERENCES Screen(screen_id)
);

CREATE TABLE User (
    user_id INT PRIMARY KEY,
    name VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(20)
);

-- updated booking table
CREATE TABLE Booking (
    booking_id INT PRIMARY KEY,
    status VARCHAR(50),
    booking_time DATETIME,
    show_id INT,
    FOREIGN KEY (show_id) REFERENCES Show(show_id)
);

CREATE TABLE BookingUsers (
    booking_id INT,
    user_id INT,
    PRIMARY KEY (booking_id, user_id),
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id)
);

-- booking_seat updated
CREATE TABLE BookingSeat (
    booking_seat_id INT PRIMARY KEY,
    status VARCHAR(50),
    booking_id INT,
    user_id INT,
    seat_id INT,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id),
    FOREIGN KEY (user_id) REFERENCES User(user_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id),
    FOREIGN KEY (booking_id, user_id) 
        REFERENCES BookingUsers(booking_id, user_id)
);

CREATE TABLE Payment (
    payment_id INT PRIMARY KEY,
    amount DECIMAL(10, 2),
    status VARCHAR(50),
    payment_date DATETIME,
    booking_id INT,
    FOREIGN KEY (booking_id) REFERENCES Booking(booking_id)
);

INSERT INTO City VALUES
(1, 'Bangalore', 'Karnataka'),
(2, 'Mumbai', 'Maharashtra');

INSERT INTO City VALUES
(3, 'Hyderabad', 'Telangana'),
(4, 'Chennai', 'Tamil Nadu'),
(5, 'Delhi', 'Delhi'),
(6, 'Kolkata', 'West Bengal'),
(7, 'Pune', 'Maharashtra'),
(8, 'Ahmedabad', 'Gujarat'),
(9, 'Jaipur', 'Rajasthan'),
(10, 'Lucknow', 'UP');

INSERT INTO Theater VALUES
(1, 'PVR Orion', 'Rajajinagar', 1),
(2, 'INOX Mall', 'Andheri', 2);

INSERT INTO Theater VALUES
(3, 'Cinepolis', 'Banjara Hills', 3),
(4, 'AGS Cinema', 'T Nagar', 4),
(5, 'PVR Saket', 'Saket', 5),
(6, 'INOX South City', 'Kolkata', 6),
(7, 'City Pride', 'Pune', 7),
(8, 'Alpha One Cinema', 'Ahmedabad', 8),
(9, 'Raj Mandir', 'Jaipur', 9),
(10, 'Wave Cinema', 'Lucknow', 10);

INSERT INTO Screen VALUES
(1, 'Screen 1', 100, 1),
(2, 'Screen 2', 80, 1),
(3, 'Screen 1', 120, 2);

INSERT INTO Screen VALUES
(4, 'Screen 2', 90, 2),
(5, 'Screen 1', 110, 3),
(6, 'Screen 1', 95, 4),
(7, 'Screen 2', 85, 5),
(8, 'Screen 1', 105, 6),
(9, 'Screen 2', 75, 7),
(10, 'Screen 1', 130, 8);

INSERT INTO Movie VALUES
(1, 'KGF', 'Action', 'Kannada', 150),
(2, 'Avengers', 'Action', 'English', 180);

INSERT INTO Movie VALUES
(3, 'RRR', 'Drama', 'Telugu', 170),
(4, 'Leo', 'Action', 'Tamil', 160),
(5, 'Dangal', 'Sports', 'Hindi', 155),
(6, 'Pathaan', 'Action', 'Hindi', 145),
(7, 'Jawan', 'Action', 'Hindi', 150),
(8, 'Pushpa', 'Action', 'Telugu', 165),
(9, 'Kantara', 'Drama', 'Kannada', 155),
(10, 'Interstellar', 'Sci-Fi', 'English', 170);

INSERT INTO Show VALUES
(1, '2026-05-01 10:00:00', '2026-05-01 12:30:00', 200.00, 1, 1),
(2, '2026-05-01 14:00:00', '2026-05-01 17:00:00', 250.00, 2, 2);

INSERT INTO Show VALUES
(3, '2026-05-01 18:00:00', '2026-05-01 21:00:00', 300.00, 3, 3),
(4, '2026-05-02 10:00:00', '2026-05-02 12:30:00', 180.00, 4, 4),
(5, '2026-05-02 14:00:00', '2026-05-02 17:00:00', 220.00, 5, 5),
(6, '2026-05-02 18:00:00', '2026-05-02 21:00:00', 260.00, 6, 6),
(7, '2026-05-03 10:00:00', '2026-05-03 12:30:00', 200.00, 7, 7),
(8, '2026-05-03 14:00:00', '2026-05-03 17:00:00', 240.00, 8, 8),
(9, '2026-05-03 18:00:00', '2026-05-03 21:00:00', 280.00, 9, 9),
(10, '2026-05-04 10:00:00', '2026-05-04 13:00:00', 320.00, 10, 10);

INSERT INTO Seat VALUES
(1, 'A1', 'Regular', 1),
(2, 'A2', 'Regular', 1),
(3, 'A3', 'Premium', 1),
(4, 'B1', 'Regular', 2),
(5, 'B2', 'Premium', 2);

INSERT INTO Seat VALUES
(6, 'C1', 'Regular', 3),
(7, 'C2', 'Premium', 3),
(8, 'D1', 'Regular', 4),
(9, 'D2', 'Premium', 5),
(10, 'E1', 'Regular', 6);


INSERT INTO User VALUES
(1, 'Raju', 'raju@example.com', '9876543210'),
(2, 'Rahul', 'rahul@example.com', '9123456780'),
(3, 'Sneha', 'sneha@example.com', '9988776655');

INSERT INTO User VALUES
(4, 'Amit', 'amit@example.com', '9012345678'),
(5, 'Neha', 'neha@example.com', '9090909090'),
(6, 'Kiran', 'kiran@example.com', '8888888888'),
(7, 'Arjun', 'arjun@example.com', '7777777777'),
(8, 'Pooja', 'pooja@example.com', '6666666666'),
(9, 'Vikram', 'vikram@example.com', '5555555555'),
(10, 'Anjali', 'anjali@example.com', '4444444444');

INSERT INTO Booking VALUES
(1, 'CONFIRMED', '2026-04-28 10:00:00', 1),
(2, 'CONFIRMED', '2026-04-28 11:00:00', 2);

INSERT INTO Booking VALUES
(3, 'CONFIRMED', '2026-04-28 12:00:00', 3),
(4, 'CONFIRMED', '2026-04-28 13:00:00', 4),
(5, 'CONFIRMED', '2026-04-28 14:00:00', 5),
(6, 'CONFIRMED', '2026-04-28 15:00:00', 6),
(7, 'CONFIRMED', '2026-04-28 16:00:00', 7),
(8, 'CONFIRMED', '2026-04-28 17:00:00', 8),
(9, 'CONFIRMED', '2026-04-28 18:00:00', 9),
(10, 'CONFIRMED', '2026-04-28 19:00:00', 10);

INSERT INTO BookingUsers VALUES
(1,1),(1,2),
(2,3);

INSERT INTO BookingUsers VALUES
(3,4),(3,5),
(4,6),
(5,7),
(6,8),
(7,9),
(8,10);

INSERT INTO BookingSeat VALUES
(1, 'BOOKED', 1, 1, 1),
(2, 'BOOKED', 1, 2, 2),
(3, 'BOOKED', 2, 3, 4);

INSERT INTO BookingSeat VALUES
(4,'BOOKED',3,4,6),
(5,'BOOKED',3,5,7),
(6,'BOOKED',4,6,8),
(7,'BOOKED',5,7,9),
(8,'BOOKED',6,8,10),
(9,'BOOKED',7,9,1),
(10,'BOOKED',8,10,2);

INSERT INTO Payment VALUES
(1, 400.00, 'SUCCESS', '2026-04-28 10:05:00', 1),
(2, 250.00, 'SUCCESS', '2026-04-28 11:05:00', 2);

INSERT INTO Payment VALUES
(3,300,'SUCCESS','2026-04-28 12:05:00',3),
(4,180,'SUCCESS','2026-04-28 13:05:00',4),
(5,220,'SUCCESS','2026-04-28 14:05:00',5),
(6,260,'SUCCESS','2026-04-28 15:05:00',6),
(7,200,'SUCCESS','2026-04-28 16:05:00',7),
(8,240,'SUCCESS','2026-04-28 17:05:00',8),
(9,280,'SUCCESS','2026-04-28 18:05:00',9),
(10,320,'SUCCESS','2026-04-28 19:05:00',10);


-- 1st query
SELECT 
    b.booking_id, 
    m.title AS movie_name, 
    t.name AS theater_name, 
    s.start_time, 
    GROUP_CONCAT(seat.seat_number) AS seats_booked
FROM Booking b
JOIN BookingUsers bu 
    ON b.booking_id = bu.booking_id
JOIN BookingSeat bs 
    ON b.booking_id = bs.booking_id 
   AND bu.user_id = bs.user_id
JOIN Seat seat 
    ON bs.seat_id = seat.seat_id
JOIN Show s 
    ON b.show_id = s.show_id
JOIN Movie m 
    ON s.movie_id = m.movie_id
JOIN Screen sc 
    ON s.screen_id = sc.screen_id
JOIN Theater t 
    ON sc.theater_id = t.theater_id
WHERE bu.user_id = 1
  AND b.booking_time BETWEEN '2026-04-28 00:00:00' 
                          AND '2026-04-28 23:59:59'
GROUP BY 
    b.booking_id, m.title, t.name, s.start_time;

-- 2nd query
SELECT 
    m.title AS movie_name,
    COUNT(b.booking_id) AS total_bookings
FROM Booking b
JOIN Show s 
    ON b.show_id = s.show_id
JOIN Movie m 
    ON s.movie_id = m.movie_id
GROUP BY m.title
ORDER BY total_bookings DESC


--3rd query
SELECT 
    s.show_id,
    m.title AS movie_name,
    s.start_time,
    COUNT(DISTINCT bs.seat_id) AS booked_seats,
    (sc.capacity - COUNT(DISTINCT bs.seat_id)) AS available_seats
FROM Show s
JOIN Movie m 
    ON s.movie_id = m.movie_id
JOIN Screen sc 
    ON s.screen_id = sc.screen_id
JOIN Theater t 
    ON sc.theater_id = t.theater_id
LEFT JOIN Booking b 
    ON s.show_id = b.show_id
LEFT JOIN BookingSeat bs 
    ON b.booking_id = bs.booking_id
WHERE t.theater_id = 1
  AND DATE(s.start_time) = '2026-05-01'
GROUP BY 
    s.show_id, m.title, s.start_time, sc.capacity;

--4th query 


BEGIN TRANSACTION;


SELECT COUNT(*) INTO @booked_count
FROM BookingSeat bs
JOIN Booking b ON bs.booking_id = b.booking_id
WHERE b.show_id = :show_id
  AND bs.seat_id IN (:seat_list);


IF @booked_count > 0 THEN
    ROLLBACK;
END IF;


INSERT INTO Booking (booking_id, status, booking_time, show_id)
VALUES (:booking_id, 'CONFIRMED', NOW(), :show_id);

INSERT INTO BookingUsers (booking_id, user_id)
VALUES (:booking_id, :user_id);

INSERT INTO BookingSeat (booking_seat_id, booking_id, user_id, seat_id, status)
VALUES 
(:id1, :booking_id, :user_id, :seat1, 'BOOKED'),
(:id2, :booking_id, :user_id, :seat2, 'BOOKED');


COMMIT;