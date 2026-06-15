-- Football Ticket Booking System
-- PostgreSQL

DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS matches;
DROP TABLE IF EXISTS users;

-- Table 1: users
CREATE TABLE users (
    user_id       INT          PRIMARY KEY,
    full_name     VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL UNIQUE,
    role          VARCHAR(50)  NOT NULL,
    phone_number  VARCHAR(20)
);

-- Table 2: matches
CREATE TABLE matches (
    match_id             INT           PRIMARY KEY,
    fixture              VARCHAR(150)  NOT NULL,
    tournament_category  VARCHAR(100)  NOT NULL,
    base_ticket_price    NUMERIC(10,2) NOT NULL,
    match_status         VARCHAR(30)   NOT NULL
);

-- Table 3: bookings
CREATE TABLE bookings (
    booking_id      INT           PRIMARY KEY,
    user_id         INT           NOT NULL,
    match_id        INT           NOT NULL,
    seat_number     VARCHAR(20),
    payment_status  VARCHAR(30),
    total_cost      NUMERIC(10,2) NOT NULL,
    CONSTRAINT fk_bookings_user
        FOREIGN KEY (user_id)  REFERENCES users(user_id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_bookings_match
        FOREIGN KEY (match_id) REFERENCES matches(match_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);
