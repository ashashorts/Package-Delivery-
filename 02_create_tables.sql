
USE package_delivery;

-- Table 1: Stores customer, shipping, and facility addresses
CREATE TABLE ADDRESS (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    street VARCHAR(150) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL
);

-- Table 2: Stores customer information and account details
CREATE TABLE CUSTOMER (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    address_id INT NOT NULL,
    account_number VARCHAR(30) UNIQUE,
    customer_type VARCHAR(30) NOT NULL,
    FOREIGN KEY (address_id)
        REFERENCES ADDRESS(address_id)
);

-- Table 3: Stores available shipping services
CREATE TABLE SERVICE (
    service_id INT AUTO_INCREMENT PRIMARY KEY,
    service_name VARCHAR(100) NOT NULL,
    delivery_speed VARCHAR(50) NOT NULL,
    base_rate DECIMAL(10,2) NOT NULL,
    CHECK (base_rate >= 0)
);


-- Table 4: Stores shipment information
CREATE TABLE SHIPMENT (
    shipment_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    origin_address_id INT NOT NULL,
    destination_address_id INT NOT NULL,
    recipient_name VARCHAR(100) NOT NULL,
    ship_date DATETIME NOT NULL,
    total_cost DECIMAL(10,2) NOT NULL,
    billing_type VARCHAR(30) NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES CUSTOMER(customer_id),
    FOREIGN KEY (origin_address_id)
        REFERENCES ADDRESS(address_id),
    FOREIGN KEY (destination_address_id)
        REFERENCES ADDRESS(address_id),
    CHECK (total_cost >= 0)
);

-- Table 5: Stores individual package information
CREATE TABLE PACKAGE (
    package_id INT AUTO_INCREMENT PRIMARY KEY,
    shipment_id INT NOT NULL,
    service_id INT NOT NULL,
    tracking_number VARCHAR(50) NOT NULL UNIQUE,
    weight DECIMAL(10,2) NOT NULL,
    package_type VARCHAR(50) NOT NULL,
    hazardous BOOLEAN NOT NULL DEFAULT FALSE,
    promised_delivery DATETIME NOT NULL,
    shipping_charge DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (shipment_id)
        REFERENCES SHIPMENT(shipment_id),
    FOREIGN KEY (service_id)
        REFERENCES SERVICE(service_id),
    CHECK (weight > 0),
    CHECK (shipping_charge >= 0)
);

-- Table 6: Stores transportation vehicles
CREATE TABLE VEHICLE (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    vehicle_type VARCHAR(30) NOT NULL,
    vehicle_number VARCHAR(30) NOT NULL UNIQUE
);

-- Table 7: Stores warehouses and distribution centers
CREATE TABLE FACILITY (
    facility_id INT AUTO_INCREMENT PRIMARY KEY,
    facility_name VARCHAR(100) NOT NULL,
    address_id INT NOT NULL,
    FOREIGN KEY (address_id)
        REFERENCES ADDRESS(address_id)
);


-- Table 8: Stores historical package tracking information
CREATE TABLE TRACKING_EVENT (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    package_id INT NOT NULL,
    vehicle_id INT,
    facility_id INT,
    event_time DATETIME NOT NULL,
    end_time DATETIME,
    status VARCHAR(50) NOT NULL,
    FOREIGN KEY (package_id)
        REFERENCES PACKAGE(package_id),
    FOREIGN KEY (vehicle_id)
        REFERENCES VEHICLE(vehicle_id),
    FOREIGN KEY (facility_id)
        REFERENCES FACILITY(facility_id),
    CHECK (end_time IS NULL OR end_time >= event_time)
);

-- Table 9: Stores successful delivery information
CREATE TABLE DELIVERY (
    delivery_id INT AUTO_INCREMENT PRIMARY KEY,
    package_id INT NOT NULL UNIQUE,
    vehicle_id INT NOT NULL,
    delivery_time DATETIME NOT NULL,
    recipient_name VARCHAR(100) NOT NULL,
    signature VARCHAR(255),
    FOREIGN KEY (package_id)
        REFERENCES PACKAGE(package_id),
    FOREIGN KEY (vehicle_id)
        REFERENCES VEHICLE(vehicle_id)
);

-- Table 10: Stores international customs information
CREATE TABLE CUSTOMS_DECLARATION (
    declaration_id INT AUTO_INCREMENT PRIMARY KEY,
    package_id INT NOT NULL UNIQUE,
    contents VARCHAR(255) NOT NULL,
    declared_value DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (package_id)
        REFERENCES PACKAGE(package_id),
    CHECK (declared_value >= 0)
);

-- Table 11: Stores customer invoices
CREATE TABLE INVOICE (
    invoice_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    billing_date DATE NOT NULL,
    due_date DATE NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES CUSTOMER(customer_id),
    CHECK (total_amount >= 0),
    CHECK (due_date >= billing_date)
);

-- Table 12: Stores individual shipment charges
CREATE TABLE INVOICE_LINE (
    invoice_line_id INT AUTO_INCREMENT PRIMARY KEY,
    invoice_id INT NOT NULL,
    shipment_id INT NOT NULL UNIQUE,
    charge_amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (invoice_id)
        REFERENCES INVOICE(invoice_id),
    FOREIGN KEY (shipment_id)
        REFERENCES SHIPMENT(shipment_id),
    CHECK (charge_amount >= 0)
);

-- Table 13: Stores customer payments
CREATE TABLE PAYMENT (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    shipment_id INT,
    invoice_id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_date DATETIME NOT NULL,
    FOREIGN KEY (shipment_id)
        REFERENCES SHIPMENT(shipment_id),
    FOREIGN KEY (invoice_id)
        REFERENCES INVOICE(invoice_id),
    CHECK (amount > 0),
    CHECK (
        (shipment_id IS NOT NULL AND invoice_id IS NULL)
        OR
        (shipment_id IS NULL AND invoice_id IS NOT NULL)
    )
);

SHOW TABLES;

