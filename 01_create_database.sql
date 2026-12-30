
CREATE DATABASE IF NOT EXISTS package_delivery;


USE package_delivery;

SELECT DATABASE();


-- ADDRESS (
    -- address_id PK,
    -- street,
    -- city,
    -- state,
    -- postal_code,
    -- country
-- )

-- CUSTOMER (
    -- customer_id PK,
    -- first_name,
    -- last_name,
    -- email,
    -- phone,
    -- address_id FK,
    -- account_number,
    -- customer_type
-- )

-- SERVICE (
    -- service_id PK,
    -- service_name,
    -- delivery_speed,
    -- base_rate
-- )

-- VEHICLE (
    -- vehicle_id PK,
    -- vehicle_type,
    -- vehicle_number
-- )

-- FACILITY (
    -- facility_id PK,
    -- facility_name,
    -- address_id FK
-- )

-- SHIPMENT (
    -- shipment_id PK,
    -- customer_id FK,
    -- origin_address_id FK,
    -- destination_address_id FK,
    -- recipient_name,
    -- ship_date,
    -- total_cost,
    -- billing_type
-- )

-- PACKAGE (
    -- package_id PK,
    -- shipment_id FK,
    -- service_id FK,
    -- tracking_number,
    -- weight,
    -- package_type,
    -- hazardous,
    -- promised_delivery,
    -- shipping_charge
-- )

-- TRACKING_EVENT (
    -- event_id PK,
    -- package_id FK,
    -- vehicle_id FK,
    -- facility_id FK,
    -- event_time,
    -- end_time,
    -- status
-- )

-- DELIVERY (
    -- delivery_id PK,
    -- package_id FK,
    -- vehicle_id FK,
    -- delivery_time,
    -- recipient_name,
    -- signature
-- )

-- CUSTOMS_DECLARATION (
    -- declaration_id PK,
    -- package_id FK,
    -- contents,
    -- declared_value
-- )

-- INVOICE (
    -- invoice_id PK,
    -- customer_id FK,
    -- billing_date,
    -- due_date,
    -- total_amount
-- )

-- INVOICE_LINE (
    -- invoice_line_id PK,
    -- invoice_id FK,
    -- shipment_id FK,
    -- charge_amount
-- )

-- PAYMENT (
    -- payment_id PK,
    -- shipment_id FK,
    -- invoice_id FK,
    -- amount,
    -- payment_method,
    -- payment_date
-- )