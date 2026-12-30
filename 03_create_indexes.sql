
USE package_delivery;

-- Improve searches for customers by street
CREATE INDEX idx_address_street
ON ADDRESS(street);

-- Improve yearly shipment and spending queries
CREATE INDEX idx_shipment_date
ON SHIPMENT(ship_date);

-- Improve searches for late packages
CREATE INDEX idx_package_promised_delivery
ON PACKAGE(promised_delivery);

-- Improve historical vehicle tracking queries
CREATE INDEX idx_tracking_vehicle_time
ON TRACKING_EVENT(vehicle_id, event_time, end_time);

-- Improve package tracking history searches
CREATE INDEX idx_tracking_package_time
ON TRACKING_EVENT(package_id, event_time);

-- Improve searches for successful vehicle deliveries
CREATE INDEX idx_delivery_vehicle_time
ON DELIVERY(vehicle_id, delivery_time);

-- Improve monthly customer billing queries
CREATE INDEX idx_invoice_customer_date
ON INVOICE(customer_id, billing_date);


SELECT
    TABLE_NAME,
    INDEX_NAME,
    COLUMN_NAME,
    SEQ_IN_INDEX
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = 'package_delivery'
AND INDEX_NAME LIKE 'idx!_%' ESCAPE '!'
ORDER BY TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;
