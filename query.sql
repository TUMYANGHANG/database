-- ===============================
-- 1. Cinema Table
-- ===============================
CREATE TABLE Cinema (
    cinema_id         NUMBER       CONSTRAINT pk_cinema PRIMARY KEY,
    cinema_title      VARCHAR2(100) NOT NULL,
    city_name         VARCHAR2(100) NOT NULL,
    cinema_address    VARCHAR2(255),
    contact_phone     VARCHAR2(20)
);

-- ===============================
-- 2. Hall Table
-- ===============================
CREATE TABLE Hall (
    hall_id           NUMBER       CONSTRAINT pk_hall PRIMARY KEY,
    hall_name         VARCHAR2(100) NOT NULL,
    seat_capacity     NUMBER       NOT NULL,
    hall_category     VARCHAR2(50),
    hall_base_price   NUMBER,
    hall_status       VARCHAR2(20),
    cinema_id         NUMBER       CONSTRAINT fk_hall_cinema REFERENCES Cinema(cinema_id)
);

-- ===============================
-- 3. Movie Table
-- ===============================
CREATE TABLE Movie (
    movie_id          NUMBER       CONSTRAINT pk_movie PRIMARY KEY,
    movie_title       VARCHAR2(150) NOT NULL,
    movie_duration    NUMBER,
    audio_language    VARCHAR2(50),
    movie_genre       VARCHAR2(50),
    release_date      DATE,
    content_rating    VARCHAR2(10),
    movie_status      VARCHAR2(20),
    poster_image      VARCHAR2(255)
);

-- ===============================
-- 4. Show Table
-- ===============================
CREATE TABLE ShowTbl (
    show_id           NUMBER       CONSTRAINT pk_show PRIMARY KEY,
    show_date         DATE NOT NULL,
    show_start_time   TIMESTAMP,
    show_ticket_price NUMBER,
    is_holiday        CHAR(1)      DEFAULT 'N' CHECK (is_holiday IN ('Y','N')),
    is_new_release    CHAR(1)      DEFAULT 'N' CHECK (is_new_release IN ('Y','N'))
);

-- ===============================
-- 5. ShowInfo Table (Junction)
-- ===============================
CREATE TABLE ShowInfo (
    hall_id           NUMBER       CONSTRAINT fk_showinfo_hall REFERENCES Hall(hall_id),
    movie_id          NUMBER       CONSTRAINT fk_showinfo_movie REFERENCES Movie(movie_id),
    show_id           NUMBER       CONSTRAINT fk_showinfo_show REFERENCES ShowTbl(show_id),
    CONSTRAINT pk_showinfo PRIMARY KEY (hall_id, movie_id, show_id)
);

-- ===============================
-- 6. Seat Table
-- ===============================
CREATE TABLE Seat (
    seat_id           NUMBER       CONSTRAINT pk_seat PRIMARY KEY,
    seat_number       VARCHAR2(10) NOT NULL,
    seat_category     VARCHAR2(50),
    seat_base_price   NUMBER,
    seat_status       VARCHAR2(20),
    hall_id           NUMBER       CONSTRAINT fk_seat_hall REFERENCES Hall(hall_id)
);

-- ===============================
-- 7. Booking Table
-- ===============================
CREATE TABLE Booking (
    booking_id        NUMBER       CONSTRAINT pk_booking PRIMARY KEY,
    booking_time      TIMESTAMP,
    booking_status    VARCHAR2(20),
    seat_id           NUMBER       CONSTRAINT fk_booking_seat REFERENCES Seat(seat_id)
);

-- ===============================
-- 8. User Table
-- ===============================
CREATE TABLE Users (
    user_id           NUMBER       CONSTRAINT pk_user PRIMARY KEY,
    user_full_name    VARCHAR2(100) NOT NULL,
    email_address     VARCHAR2(100) CONSTRAINT uq_user_email UNIQUE,
    login_password    VARCHAR2(255) NOT NULL,
    user_address      VARCHAR2(255),
    contact_number    VARCHAR2(20),
    profile_image     VARCHAR2(255)
);

-- ===============================
-- 9. BookingInfo Table (Junction)
-- ===============================
CREATE TABLE BookingInfo (
    booking_id        NUMBER       CONSTRAINT fk_binfo_booking REFERENCES Booking(booking_id),
    user_id           NUMBER       CONSTRAINT fk_binfo_user REFERENCES Users(user_id),
    show_id           NUMBER       CONSTRAINT fk_binfo_show REFERENCES ShowTbl(show_id),
    CONSTRAINT pk_bookinginfo PRIMARY KEY (booking_id, user_id, show_id)
);

-- ===============================
-- 10. Ticket Table
-- ===============================
CREATE TABLE Ticket (
    ticket_id         NUMBER       CONSTRAINT pk_ticket PRIMARY KEY,
    ticket_issued_time TIMESTAMP,
    ticket_status     VARCHAR2(20),
    booking_id        NUMBER       CONSTRAINT fk_ticket_booking REFERENCES Booking(booking_id)
);

-- ===============================
-- 11. Payment Table
-- ===============================
CREATE TABLE Payment (
    payment_id        NUMBER       CONSTRAINT pk_payment PRIMARY KEY,
    payment_method    VARCHAR2(50),
    payment_amount    NUMBER,
    payment_status    VARCHAR2(20),
    booking_id        NUMBER       CONSTRAINT fk_payment_booking REFERENCES Booking(booking_id)
);

-- ===============================
-- 1. Cinema
-- ===============================
INSERT INTO Cinema (cinema_id, cinema_title, city_name, cinema_address, contact_phone) VALUES
(1, 'Galaxy Cinema', 'Kathmandu', 'Thamel, Kathmandu', '9801000001'),
(2, 'Star Cineplex', 'Lalitpur', 'Patan Dhoka, Lalitpur', '9801000002'),
(3, 'Sunrise Movies', 'Bhaktapur', 'Durbar Square, Bhaktapur', '9801000003'),
(4, 'Mega Cinemas', 'Kathmandu', 'New Baneshwor, Kathmandu', '9801000004'),
(5, 'Cine World', 'Lalitpur', 'Jawalakhel, Lalitpur', '9801000005');

-- ===============================
-- 2. Hall
-- ===============================
INSERT INTO Hall (hall_id, hall_name, seat_capacity, hall_category, hall_base_price, hall_status, cinema_id) VALUES
(1, 'Hall A', 100, 'Standard', 300, 'Active', 1),
(2, 'Hall B', 80, 'VIP', 500, 'Active', 1),
(3, 'Hall C', 120, 'Standard', 250, 'Inactive', 2),
(4, 'Hall D', 150, 'VIP', 600, 'Active', 3),
(5, 'Hall E', 90, 'Standard', 350, 'Active', 4);

-- ===============================
-- 3. Movie
-- ===============================
INSERT INTO Movie (movie_id, movie_title, movie_duration, audio_language, movie_genre, release_date, content_rating, movie_status, poster_image) VALUES
(1, 'The Great Adventure', 120, 'English', 'Action', DATE '2026-01-10', 'PG-13', 'Now Showing', 'great_adventure.jpg'),
(2, 'Love in Kathmandu', 140, 'Nepali', 'Romance', DATE '2026-02-14', 'PG', 'Now Showing', 'love_kathmandu.jpg'),
(3, 'Mystery of Himalayas', 110, 'English', 'Mystery', DATE '2026-03-01', 'PG-13', 'Upcoming', 'himalayas_mystery.jpg'),
(4, 'Comedy Nights', 95, 'Nepali', 'Comedy', DATE '2026-01-20', 'PG', 'Now Showing', 'comedy_nights.jpg'),
(5, 'Sci-Fi Odyssey', 150, 'English', 'Sci-Fi', DATE '2026-02-01', 'PG-13', 'Upcoming', 'sci_fi_odyssey.jpg');

-- ===============================
-- 4. ShowTbl
-- ===============================
INSERT INTO ShowTbl (show_id, show_date, show_start_time, show_ticket_price, is_holiday, is_new_release) VALUES
(1, DATE '2026-03-10', TIMESTAMP '2026-03-10 10:00:00', 350, 'N', 'Y'),
(2, DATE '2026-03-10', TIMESTAMP '2026-03-10 14:00:00', 400, 'N', 'Y'),
(3, DATE '2026-03-11', TIMESTAMP '2026-03-11 12:00:00', 300, 'Y', 'N'),
(4, DATE '2026-03-11', TIMESTAMP '2026-03-11 16:00:00', 500, 'Y', 'N'),
(5, DATE '2026-03-12', TIMESTAMP '2026-03-12 18:00:00', 450, 'N', 'Y');

-- ===============================
-- 5. ShowInfo
-- ===============================
INSERT INTO ShowInfo (hall_id, movie_id, show_id) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5);

-- ===============================
-- 6. Seat
-- ===============================
INSERT INTO Seat (seat_id, seat_number, seat_category, seat_base_price, seat_status, hall_id) VALUES
(1, 'A1', 'Standard', 300, 'Available', 1),
(2, 'A2', 'Standard', 300, 'Booked', 1),
(3, 'B1', 'VIP', 500, 'Available', 2),
(4, 'B2', 'VIP', 500, 'Available', 2),
(5, 'C1', 'Standard', 250, 'Available', 3),
(6, 'C2', 'Standard', 250, 'Booked', 3),
(7, 'D1', 'VIP', 600, 'Available', 4),
(8, 'E1', 'Standard', 350, 'Available', 5);

-- ===============================
-- 7. Booking
-- ===============================
INSERT INTO Booking (booking_id, booking_time, booking_status, seat_id) VALUES
(1, TIMESTAMP '2026-03-01 09:00:00', 'Confirmed', 2),
(2, TIMESTAMP '2026-03-01 10:00:00', 'Pending', 3),
(3, TIMESTAMP '2026-03-01 11:00:00', 'Confirmed', 6),
(4, TIMESTAMP '2026-03-01 12:00:00', 'Cancelled', 7),
(5, TIMESTAMP '2026-03-01 13:00:00', 'Confirmed', 8);

-- ===============================
-- 8. Users
-- ===============================
INSERT INTO Users (user_id, user_full_name, email_address, login_password, user_address, contact_number, profile_image) VALUES
(1, 'Bhair Lawati', 'bhair@example.com', 'pass123', 'Kathmandu', '9801000001', 'bhair.jpg'),
(2, 'Nisha Magar', 'nisha@example.com', 'pass456', 'Lalitpur', '9801000002', 'nisha.jpg'),
(3, 'Sita Sharma', 'sita@example.com', 'pass789', 'Bhaktapur', '9801000003', 'sita.jpg'),
(4, 'Ram Thapa', 'ram@example.com', 'pass321', 'Kathmandu', '9801000004', 'ram.jpg'),
(5, 'Hari KC', 'hari@example.com', 'pass654', 'Lalitpur', '9801000005', 'hari.jpg');

-- ===============================
-- 9. BookingInfo
-- ===============================
INSERT INTO BookingInfo (booking_id, user_id, show_id) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5);

-- ===============================
-- 10. Ticket
-- ===============================
INSERT INTO Ticket (ticket_id, ticket_issued_time, ticket_status, booking_id) VALUES
(1, TIMESTAMP '2026-03-01 09:05:00', 'Issued', 1),
(2, TIMESTAMP '2026-03-01 10:05:00', 'Pending', 2),
(3, TIMESTAMP '2026-03-01 11:05:00', 'Issued', 3),
(4, TIMESTAMP '2026-03-01 12:05:00', 'Cancelled', 4),
(5, TIMESTAMP '2026-03-01 13:05:00', 'Issued', 5);

-- ===============================
-- 11. Payment
-- ===============================
INSERT INTO Payment (payment_id, payment_method, payment_amount, payment_status, booking_id) VALUES
(1, 'Card', 300, 'Paid', 1),
(2, 'Cash', 500, 'Pending', 2),
(3, 'Card', 250, 'Paid', 3),
(4, 'Online', 600, 'Cancelled', 4),
(5, 'Card', 350, 'Paid', 5);