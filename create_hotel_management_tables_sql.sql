use hotel_management;
CREATE DATABASE IF NOT EXISTS hotel_management;

USE hotel_management;


-- 1. ROOM TYPES
CREATE TABLE room_types (
    room_type_id INT AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL,
    price_per_night DECIMAL(10,2) NOT NULL,
    capacity INT NOT NULL,
    description VARCHAR(255),

    PRIMARY KEY (room_type_id),
    CHECK (price_per_night >= 0),
    CHECK (capacity > 0)
);


-- 2. CUSTOMERS
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone_number VARCHAR(20),
    nationality VARCHAR(50),

    PRIMARY KEY (customer_id),
    UNIQUE (email)
);


-- 3. ROOMS
CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT,
    room_number INT NOT NULL,
    floor_number INT NOT NULL,
    room_type_id INT NOT NULL,
    room_status VARCHAR(30) NOT NULL,

    PRIMARY KEY (room_id),
    UNIQUE (room_number),

    FOREIGN KEY (room_type_id)
        REFERENCES room_types(room_type_id),

    CHECK (room_status IN ('Available', 'Occupied', 'Maintenance'))
);


-- 4. RESERVATIONS
CREATE TABLE reservations (
    reservation_id INT AUTO_INCREMENT,
    customer_id INT NOT NULL,
    room_id INT NOT NULL,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    reservation_status VARCHAR(30) NOT NULL,

    PRIMARY KEY (reservation_id),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (room_id)
        REFERENCES rooms(room_id),

    CHECK (check_out_date > check_in_date),
    CHECK (reservation_status IN ('Booked', 'Checked-in', 'Checked-out', 'Cancelled'))
);


-- 5. SERVICES
CREATE TABLE services (
    service_id INT AUTO_INCREMENT,
    service_name VARCHAR(100) NOT NULL,
    service_price DECIMAL(10,2) NOT NULL,
    description VARCHAR(255),

    PRIMARY KEY (service_id),
    CHECK (service_price >= 0)
);


-- 6. RESERVATION SERVICES
CREATE TABLE reservation_services (
    reservation_service_id INT AUTO_INCREMENT,
    reservation_id INT NOT NULL,
    service_id INT NOT NULL,
    quantity INT NOT NULL,
    service_date DATE NOT NULL,

    PRIMARY KEY (reservation_service_id),

    FOREIGN KEY (reservation_id)
        REFERENCES reservations(reservation_id),

    FOREIGN KEY (service_id)
        REFERENCES services(service_id),

    CHECK (quantity > 0)
);

