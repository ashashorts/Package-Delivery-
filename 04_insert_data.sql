
USE package_delivery;

-- Insert sample customer and facility addresses
INSERT INTO ADDRESS
(address_id, street, city, state, postal_code, country)
VALUES
(1, '100 Peachtree Street', 'Atlanta', 'GA', '30303', 'USA'),
(2, '100 Peachtree Street', 'Atlanta', 'GA', '30303', 'USA'),
(3, '100 Peachtree Street', 'Atlanta', 'GA', '30303', 'USA'),
(4, '250 Spring Street', 'Atlanta', 'GA', '30308', 'USA'),
(5, '400 Main Street', 'Dallas', 'TX', '75201', 'USA'),
(6, '520 Oak Avenue', 'Miami', 'FL', '33101', 'USA'),
(7, '610 Market Street', 'San Francisco', 'CA', '94103', 'USA'),
(8, '720 Broadway', 'New York', 'NY', '10003', 'USA'),
(9, '830 Lake Street', 'Chicago', 'IL', '60601', 'USA'),
(10, '940 Pine Street', 'Seattle', 'WA', '98101', 'USA');

-- Add international destination addresses
INSERT INTO ADDRESS
(address_id, street, city, state, postal_code, country)
VALUES
(11, '150 King Street', 'Toronto', 'ON', 'M5H 1J9', 'Canada'),
(12, '200 Oxford Street', 'London', NULL, 'W1D 1NU', 'UK');


-- Insert sample customers
INSERT INTO CUSTOMER
(customer_id, first_name, last_name, email, phone,
 address_id, account_number, customer_type)
VALUES
(1, 'James', 'Wilson', 'james@example.com', '404-555-0101', 1, 'ACC1001', 'Contract'),
(2, 'Sarah', 'Johnson', 'sarah@example.com', '404-555-0102', 2, 'ACC1002', 'Contract'),
(3, 'Michael', 'Brown', 'michael@example.com', '404-555-0103', 3, NULL, 'Individual'),
(4, 'Emily', 'Davis', 'emily@example.com', '404-555-0104', 4, 'ACC1004', 'Contract'),
(5, 'David', 'Miller', 'david@example.com', '214-555-0105', 5, NULL, 'Individual'),
(6, 'Jessica', 'Taylor', 'jessica@example.com', '305-555-0106', 6, NULL, 'Individual'),
(7, 'Daniel', 'Anderson', 'daniel@example.com', '415-555-0107', 7, 'ACC1007', 'Contract'),
(8, 'Ashley', 'Thomas', 'ashley@example.com', '212-555-0108', 8, NULL, 'Individual'),
(9, 'Robert', 'Jackson', 'robert@example.com', '312-555-0109', 9, 'ACC1009', 'Contract'),
(10, 'Amanda', 'White', 'amanda@example.com', '206-555-0110', 10, NULL, 'Individual');



-- Insert available shipping services
INSERT INTO SERVICE
(service_id, service_name, delivery_speed, base_rate)
VALUES
(1, 'Standard Ground', '5 Business Days', 12.99),
(2, 'Express Shipping', '2 Business Days', 24.99),
(3, 'Overnight Shipping', '1 Business Day', 49.99),
(4, 'International Standard', '7 Business Days', 59.99),
(5, 'International Express', '3 Business Days', 99.99),
(6, 'Economy Shipping', '7 Business Days', 8.99);


-- Insert transportation vehicles
INSERT INTO VEHICLE
(vehicle_id, vehicle_type, vehicle_number)
VALUES
(1, 'Truck', '1721'),
(2, 'Truck', '1722'),
(3, 'Truck', '1723'),
(4, 'Truck', '1724'),
(5, 'Plane', 'FL500'),
(6, 'Plane', 'FL501');

-- Insert distribution facilities
INSERT INTO FACILITY
(facility_id, facility_name, address_id)
VALUES
(1, 'Atlanta Distribution Center', 4),
(2, 'Dallas Distribution Center', 5),
(3, 'Miami Distribution Center', 6),
(4, 'New York Distribution Center', 8),
(5, 'Toronto Distribution Center', 11);


-- Insert customer shipments
INSERT INTO SHIPMENT
(shipment_id, customer_id, origin_address_id,
 destination_address_id, recipient_name,
 ship_date, total_cost, billing_type)
VALUES
(1, 1, 1, 5, 'Olivia Martin','2026-10-02 09:00:00', 37.98, 'Account'),
(2, 1, 1, 6, 'Noah Clark','2026-10-10 10:00:00', 49.99, 'Account'),
(3, 2, 2, 8, 'Sophia Lewis','2026-10-12 08:30:00', 24.99, 'Account'),
(4, 3, 3, 9, 'Liam Walker','2026-10-15 11:00:00', 12.99, 'Credit Card'),
(5, 4, 4, 11, 'Emma Hall','2026-10-18 09:00:00', 159.98, 'Account'),
(6, 5, 5, 1, 'James Wilson','2026-10-20 13:00:00', 8.99, 'Prepaid'),
(7, 6, 6, 7, 'Ava Allen','2026-10-22 10:00:00', 24.99, 'Credit Card'),
(8, 7, 7, 12, 'Lucas Young','2026-10-25 08:00:00', 99.99, 'Account'),
(9, 8, 8, 10, 'Mia King','2026-11-10 09:00:00', 49.99, 'Credit Card'),
(10, 9, 9, 4, 'Emily Davis','2026-11-15 10:00:00', 12.99, 'Account'),
(11, 10, 10, 2, 'Sarah Johnson','2026-11-18 08:00:00', 24.99, 'Prepaid'),
(12, 1, 1, 8, 'Ethan Wright','2026-11-20 08:00:00', 50.97, 'Account'),
(13, 2, 2, 6, 'Isabella Scott','2026-11-20 09:00:00', 24.99, 'Account'),
(14, 1, 1, 9, 'Henry Green','2026-06-10 10:00:00', 12.99, 'Account'),
(15, 4, 4, 12, 'Charlotte Baker','2026-08-15 09:00:00', 99.99, 'Account');


-- Insert individual packages
INSERT INTO PACKAGE
(package_id, shipment_id, service_id, tracking_number,
 weight, package_type, hazardous,
 promised_delivery, shipping_charge)
VALUES
(1, 1, 1, 'PKG1001', 2.50, 'Small Box', FALSE,'2026-10-09 18:00:00', 12.99),
(2, 1, 2, 'PKG1002', 4.00, 'Medium Box', FALSE,'2026-10-06 18:00:00', 24.99),
(3, 2, 3, 'PKG1003', 1.20, 'Envelope', FALSE,'2026-10-12 18:00:00', 49.99),
(4, 3, 2, 'PKG1004', 3.50, 'Small Box', FALSE,'2026-10-14 18:00:00', 24.99),
(5, 4, 1, 'PKG1005', 5.00, 'Medium Box', FALSE,'2026-10-22 18:00:00', 12.99),
(6, 5, 4, 'PKG1006', 8.00, 'Large Box', FALSE,'2026-10-27 18:00:00', 59.99),
(7, 5, 5, 'PKG1007', 2.00, 'Small Box', FALSE,'2026-10-21 18:00:00', 99.99),
(8, 6, 6, 'PKG1008', 1.50, 'Small Box', FALSE,'2026-10-29 18:00:00', 8.99),
(9, 7, 2, 'PKG1009', 6.00, 'Medium Box', TRUE,'2026-10-26 18:00:00', 24.99),
(10, 8, 5, 'PKG1010', 3.00, 'Small Box', FALSE,'2026-10-28 18:00:00', 99.99),
(11, 9, 3, 'PKG1011', 0.50, 'Envelope', FALSE,'2026-11-11 18:00:00', 49.99),
(12, 10, 1, 'PKG1012', 7.50, 'Large Box', FALSE,'2026-11-20 18:00:00', 12.99),
(13, 11, 2, 'PKG1013', 2.00, 'Small Box', FALSE,'2026-11-20 18:00:00', 24.99),
(14, 12, 1, 'PKG1014', 4.50, 'Medium Box', FALSE,'2026-11-27 18:00:00', 12.99),
(15, 12, 2, 'PKG1015', 2.30, 'Small Box', FALSE,'2026-11-24 18:00:00', 24.99),
(16, 12, 1, 'PKG1016', 5.50, 'Medium Box', FALSE,'2026-11-27 18:00:00', 12.99),
(17, 13, 2, 'PKG1017', 3.20, 'Small Box', FALSE,'2026-11-24 18:00:00', 24.99),
(18, 14, 1, 'PKG1018', 2.50, 'Small Box', FALSE,'2026-06-17 18:00:00', 12.99),
(19, 15, 5, 'PKG1019', 4.00, 'Medium Box', FALSE,'2026-08-19 18:00:00', 99.99);


-- Insert historical package tracking records
INSERT INTO TRACKING_EVENT
(event_id, package_id, vehicle_id, facility_id,
 event_time, end_time, status)
VALUES
(1, 1, NULL, 1, '2026-10-02 10:00:00', '2026-10-03 08:00:00', 'At Facility'),
(2, 1, 2, NULL, '2026-10-03 08:00:00', '2026-10-08 12:00:00', 'In Transit'),
(3, 2, 2, NULL, '2026-10-02 12:00:00', '2026-10-06 14:00:00', 'In Transit'),
(4, 3, 3, NULL, '2026-10-10 12:00:00', '2026-10-12 10:00:00', 'In Transit'),
(5, 4, 4, NULL, '2026-10-12 10:00:00', '2026-10-15 11:00:00', 'In Transit'),
(6, 5, 2, NULL, '2026-10-15 13:00:00', '2026-10-21 14:00:00', 'In Transit'),
(7, 6, 5, NULL, '2026-10-19 08:00:00', '2026-10-23 09:00:00', 'In Transit'),
(8, 6, NULL, 5, '2026-10-23 09:00:00', '2026-10-26 08:00:00', 'At Facility'),
(9, 6, 3, NULL, '2026-10-26 08:00:00', '2026-10-26 13:00:00', 'In Transit'),
(10, 7, 3, NULL, '2026-10-18 12:00:00', '2026-10-21 15:00:00', 'In Transit'),
(11, 8, 2, NULL, '2026-10-20 15:00:00', '2026-10-28 11:00:00', 'In Transit'),
(12, 9, 3, NULL, '2026-10-22 12:00:00', '2026-10-27 10:00:00', 'In Transit'),
(13, 10, 4, NULL, '2026-10-25 12:00:00', '2026-10-28 14:00:00', 'In Transit'),
(14, 11, 4, NULL, '2026-11-10 11:00:00', '2026-11-11 13:00:00', 'In Transit'),
(15, 12, 2, NULL, '2026-11-15 12:00:00', '2026-11-21 14:00:00', 'In Transit'),
(16, 13, 3, NULL, '2026-11-18 10:00:00', '2026-11-20 12:00:00', 'In Transit'),

-- Packages involved in the truck 1721 crash
(17, 14, NULL, 1, '2026-11-20 10:00:00', '2026-11-23 08:00:00', 'At Facility'),
(18, 14, 1, NULL, '2026-11-23 08:00:00', '2026-11-23 14:00:00', 'In Transit'),
(19, 15, 1, NULL, '2026-11-23 08:00:00', '2026-11-23 14:00:00', 'In Transit'),
(20, 17, 1, NULL, '2026-11-23 09:00:00', '2026-11-23 14:00:00', 'In Transit'),

-- Package delivered before the crash
(21, 16, 1, NULL, '2026-11-23 08:00:00', '2026-11-23 11:30:00', 'In Transit'),

-- Earlier shipments
(22, 18, 2, NULL, '2026-06-10 12:00:00', '2026-06-16 13:00:00', 'In Transit'),
(23, 19, 4, NULL, '2026-08-15 12:00:00', '2026-08-19 15:00:00', 'In Transit'),

-- Record the outcome of the crash
(24, 14, NULL, NULL, '2026-11-23 14:00:00', NULL, 'Destroyed'),
(25, 15, NULL, NULL, '2026-11-23 14:00:00', NULL, 'Destroyed'),
(26, 17, NULL, NULL, '2026-11-23 14:00:00', NULL, 'Destroyed');


-- Insert successful package deliveries
INSERT INTO DELIVERY
(delivery_id, package_id, vehicle_id,
 delivery_time, recipient_name, signature)
VALUES
(1, 1, 2, '2026-10-08 12:00:00', 'Olivia Martin', 'O. Martin'),
(2, 2, 2, '2026-10-06 14:00:00', 'Olivia Martin', 'O. Martin'),
(3, 3, 3, '2026-10-12 10:00:00', 'Noah Clark', 'N. Clark'),
(4, 4, 4, '2026-10-15 11:00:00', 'Sophia Lewis', 'S. Lewis'),
(5, 5, 2, '2026-10-21 14:00:00', 'Liam Walker', 'L. Walker'),
(6, 6, 3, '2026-10-26 13:00:00', 'Emma Hall', 'E. Hall'),
(7, 7, 3, '2026-10-21 15:00:00', 'Emma Hall', 'E. Hall'),
(8, 8, 2, '2026-10-28 11:00:00', 'James Wilson', 'J. Wilson'),
(9, 9, 3, '2026-10-27 10:00:00', 'Ava Allen', 'A. Allen'),
(10, 10, 4, '2026-10-28 14:00:00', 'Lucas Young', 'L. Young'),
(11, 11, 4, '2026-11-11 13:00:00', 'Mia King', 'M. King'),
(12, 12, 2, '2026-11-21 14:00:00', 'Emily Davis', 'E. Davis'),
(13, 13, 3, '2026-11-20 12:00:00', 'Sarah Johnson', 'S. Johnson'),
(14, 16, 1, '2026-11-23 11:30:00', 'Ethan Wright', 'E. Wright'),
(15, 18, 2, '2026-06-16 13:00:00', 'Henry Green', 'H. Green'),
(16, 19, 4, '2026-08-19 15:00:00', 'Charlotte Baker', 'C. Baker');

-- Insert international customs declarations
INSERT INTO CUSTOMS_DECLARATION
(declaration_id, package_id, contents, declared_value)
VALUES
(1, 6, 'Clothing and accessories', 250.00),
(2, 7, 'Electronic accessories', 150.00),
(3, 10, 'Books and educational materials', 120.00),
(4, 19, 'Computer accessories', 350.00);


-- Insert monthly customer invoices
INSERT INTO INVOICE
(invoice_id, customer_id, billing_date, due_date, total_amount)
VALUES
(1, 1, '2026-10-31', '2026-11-30', 87.97),
(2, 2, '2026-10-31', '2026-11-30', 24.99),
(3, 4, '2026-10-31', '2026-11-30', 159.98),
(4, 7, '2026-10-31', '2026-11-30', 99.99),
(5, 1, '2026-11-30', '2026-12-30', 50.97),
(6, 2, '2026-11-30', '2026-12-30', 24.99),
(7, 9, '2026-11-30', '2026-12-30', 12.99),
(8, 1, '2026-06-30', '2026-07-30', 12.99),
(9, 4, '2026-08-31', '2026-09-30', 99.99);


-- Insert itemized invoice charges
INSERT INTO INVOICE_LINE
(invoice_line_id, invoice_id, shipment_id, charge_amount)
VALUES
(1, 1, 1, 37.98),
(2, 1, 2, 49.99),
(3, 2, 3, 24.99),
(4, 3, 5, 159.98),
(5, 4, 8, 99.99),
(6, 5, 12, 50.97),
(7, 6, 13, 24.99),
(8, 7, 10, 12.99),
(9, 8, 14, 12.99),
(10, 9, 15, 99.99);


-- Insert direct shipment and monthly invoice payments
INSERT INTO PAYMENT
(payment_id, shipment_id, invoice_id,
 amount, payment_method, payment_date)
VALUES

-- Individual shipment payments
(1, 4, NULL, 12.99, 'Credit Card', '2026-10-15 11:00:00'),
(2, 6, NULL, 8.99, 'Debit Card', '2026-10-20 13:00:00'),
(3, 7, NULL, 24.99, 'Credit Card', '2026-10-22 10:00:00'),
(4, 9, NULL, 49.99, 'Credit Card', '2026-11-10 09:00:00'),
(5, 11, NULL, 24.99, 'Debit Card', '2026-11-18 08:00:00'),

-- Monthly invoice payments
(6, NULL, 1, 87.97, 'Bank Transfer', '2026-11-05 10:00:00'),
(7, NULL, 2, 24.99, 'Credit Card', '2026-11-10 11:00:00'),
(8, NULL, 3, 100.00, 'Bank Transfer', '2026-11-15 09:00:00'),
(9, NULL, 4, 99.99, 'Credit Card', '2026-11-20 14:00:00'),
(10, NULL, 8, 12.99, 'Bank Transfer', '2026-07-10 10:00:00'),
(11, NULL, 9, 99.99, 'Bank Transfer', '2026-09-15 10:00:00');

SELECT 'INVOICE' AS table_name, COUNT(*) AS row_count
FROM INVOICE
UNION ALL
SELECT 'INVOICE_LINE', COUNT(*) FROM INVOICE_LINE
UNION ALL
SELECT 'PAYMENT', COUNT(*) FROM PAYMENT;