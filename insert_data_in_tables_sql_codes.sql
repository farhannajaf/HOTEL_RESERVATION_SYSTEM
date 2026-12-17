USE hotel_management;
INSERT INTO room_types
(type_name, price_per_night, capacity, description)
VALUES
('Single', 70.00, 1, 'Room for one guest'),
('Double', 110.00, 2, 'Room for two guests'),
('Deluxe', 160.00, 2, 'Premium room with extra facilities'),
('Suite', 250.00, 4, 'Large luxury room');


INSERT INTO customers
(first_name, last_name, email, phone_number, nationality)
VALUES
('Ahmed', 'Khan', 'ahmed@gmail.com', '55510001', 'Pakistani'),
('James', 'Wilson', 'james@gmail.com', '55510002', 'British'),
('Sophia', 'Miller', 'sophia@gmail.com', '55510003', 'American'),
('Omar', 'Hassan', 'omar@gmail.com', '55510004', 'Egyptian'),
('Emily', 'Brown', 'emily@gmail.com', '55510005', 'Canadian'),
('Ali', 'Raza', 'ali@gmail.com', '55510006', 'Pakistani'),
('Daniel', 'Smith', 'daniel@gmail.com', '55510007', 'Australian'),
('Maria', 'Garcia', 'maria@gmail.com', '55510008', 'Spanish'),
('Hassan', 'Malik', 'hassan@gmail.com', '55510009', 'Pakistani'),
('Emma', 'Taylor', 'emma@gmail.com', '55510010', 'German');

INSERT INTO rooms
(room_number, floor_number, room_type_id, room_status)
VALUES
(101, 1, 1, 'Available'),
(102, 1, 2, 'Occupied'),
(103, 1, 2, 'Available'),
(104, 1, 3, 'Maintenance'),
(201, 2, 1, 'Available'),
(202, 2, 2, 'Occupied'),
(203, 2, 3, 'Available'),
(204, 2, 4, 'Available'),
(301, 3, 2, 'Available'),
(302, 3, 3, 'Occupied'),
(303, 3, 4, 'Available'),
(304, 3, 1, 'Available');

INSERT INTO reservations
(customer_id, room_id, check_in_date, check_out_date, reservation_status)
VALUES
(1, 1, '2026-12-15', '2026-12-18', 'Booked'),
(2, 2, '2026-12-08', '2026-12-12', 'Checked-in'),
(3, 3, '2026-12-20', '2026-12-23', 'Booked'),
(4, 5, '2026-11-01', '2026-11-04', 'Checked-out'),
(5, 6, '2026-12-09', '2026-12-13', 'Checked-in'),
(6, 7, '2026-12-22', '2026-12-25', 'Booked'),
(7, 8, '2026-10-10', '2026-10-14', 'Checked-out'),
(8, 9, '2026-12-27', '2026-12-30', 'Booked'),
(9, 10, '2026-12-07', '2026-12-11', 'Checked-out'),
(10, 11, '2027-01-05', '2027-01-09', 'Booked'),
(1, 12, '2026-09-01', '2026-09-03', 'Checked-out'),
(2, 3, '2026-08-10', '2026-08-12', 'Cancelled'),
(3, 5, '2026-07-15', '2026-07-18', 'Checked-out'),
(4, 7, '2027-01-12', '2027-01-15', 'Booked'),
(5, 9, '2026-06-20', '2026-06-22', 'Checked-out');


INSERT INTO services
(service_name, service_price, description)
VALUES
('Breakfast', 15.00, 'Daily breakfast service'),
('Room Service', 20.00, 'Food delivered to room'),
('Laundry', 12.00, 'Clothes washing service'),
('Airport Transfer', 40.00, 'Transport to and from airport'),
('Spa', 50.00, 'Spa and relaxation service'),
('Gym Access', 10.00, 'Access to hotel gym');


INSERT INTO reservation_services
(reservation_id, service_id, quantity, service_date)
VALUES
(1, 1, 2, '2026-12-16'),
(1, 2, 1, '2026-12-16'),
(2, 1, 3, '2026-12-09'),
(2, 3, 1, '2026-12-10'),
(3, 4, 1, '2026-12-20'),
(3, 1, 2, '2026-12-21'),
(4, 5, 1, '2026-11-02'),
(4, 6, 2, '2026-11-03'),
(5, 1, 2, '2026-12-10'),
(5, 2, 2, '2026-12-11'),
(6, 3, 1, '2026-12-23'),
(7, 4, 1, '2026-10-10'),
(8, 1, 3, '2026-12-28'),
(9, 5, 1, '2026-12-09'),
(10, 6, 2, '2027-01-06');

	SELECT * FROM room_types;

SELECT * FROM customers;

SELECT * FROM rooms;

SELECT * FROM reservations;

SELECT * FROM services;

SELECT * FROM reservation_services;