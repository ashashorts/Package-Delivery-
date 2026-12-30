USE package_delivery;

-- Query 1: Identify customers affected by the truck crash
SELECT DISTINCT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.phone
FROM CUSTOMER c
JOIN SHIPMENT s
    ON c.customer_id = s.customer_id
JOIN PACKAGE p
    ON s.shipment_id = p.shipment_id
JOIN TRACKING_EVENT t
    ON p.package_id = t.package_id
JOIN VEHICLE v
    ON t.vehicle_id = v.vehicle_id
WHERE v.vehicle_number = '1721'
AND v.vehicle_type = 'Truck'
AND t.event_time <= '2026-11-23 14:00:00'
AND (t.end_time >= '2026-11-23 14:00:00'
     OR t.end_time IS NULL)
ORDER BY c.customer_id;

-- Query 2: Identify recipients affected by the truck crash
SELECT DISTINCT
    s.recipient_name,
    a.street,
    a.city,
    a.state,
    a.postal_code
FROM SHIPMENT s
JOIN PACKAGE p
    ON s.shipment_id = p.shipment_id
JOIN TRACKING_EVENT t
    ON p.package_id = t.package_id
JOIN VEHICLE v
    ON t.vehicle_id = v.vehicle_id
JOIN ADDRESS a
    ON s.destination_address_id = a.address_id
WHERE v.vehicle_number = '1721'
AND v.vehicle_type = 'Truck'
AND t.event_time <= '2026-11-23 14:00:00'
AND (t.end_time >= '2026-11-23 14:00:00'
     OR t.end_time IS NULL)
ORDER BY s.recipient_name;

-- Query 3: Find the last successful delivery by truck 1721
SELECT
    v.vehicle_number,
    p.tracking_number,
    d.recipient_name,
    d.delivery_time
FROM DELIVERY d
JOIN VEHICLE v
    ON d.vehicle_id = v.vehicle_id
JOIN PACKAGE p
    ON d.package_id = p.package_id
WHERE v.vehicle_number = '1721'
AND v.vehicle_type = 'Truck'
AND d.delivery_time < '2026-11-23 14:00:00'
ORDER BY d.delivery_time DESC
LIMIT 1;

-- Query 4: Customer with the most packages shipped
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(p.package_id) AS total_packages
FROM CUSTOMER c
JOIN SHIPMENT s
    ON c.customer_id = s.customer_id
JOIN PACKAGE p
    ON s.shipment_id = p.shipment_id
WHERE s.ship_date >= DATE_SUB(NOW(), INTERVAL 1 YEAR)
AND s.ship_date <= NOW()
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_packages DESC
LIMIT 1;

-- Query 5: Customer with the highest shipping expenditure
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(s.total_cost) AS total_spent
FROM CUSTOMER c
JOIN SHIPMENT s
    ON c.customer_id = s.customer_id
WHERE s.ship_date >= DATE_SUB(NOW(), INTERVAL 1 YEAR)
AND s.ship_date <= NOW()
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 1;

-- Query 6: Find the street with the most customers
SELECT
    a.street,
    a.city,
    a.state,
    a.country,
    COUNT(c.customer_id) AS total_customers
FROM ADDRESS a
JOIN CUSTOMER c
    ON a.address_id = c.address_id
GROUP BY a.street, a.city, a.state, a.country
ORDER BY total_customers DESC
LIMIT 1;

-- Query 7: Identify late and overdue packages
SELECT
    p.package_id,
    p.tracking_number,
    s.recipient_name,
    p.promised_delivery,
    d.delivery_time,
    CASE
        WHEN d.delivery_time IS NULL
            THEN 'Not Delivered'
        ELSE 'Delivered Late'
    END AS delivery_status
FROM PACKAGE p
JOIN SHIPMENT s
    ON p.shipment_id = s.shipment_id
LEFT JOIN DELIVERY d
    ON p.package_id = d.package_id
WHERE d.delivery_time > p.promised_delivery
OR (
    d.delivery_time IS NULL
    AND p.promised_delivery < NOW()
)
ORDER BY p.promised_delivery;

-- Query 8: Generate a simple monthly bill
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    CONCAT_WS(', ', a.street, a.city, a.state,
              a.postal_code, a.country) AS address,
    i.invoice_id,
    i.total_amount AS total_billed,
    COALESCE(p.total_paid, 0) AS amount_paid,
    i.total_amount - COALESCE(p.total_paid, 0) AS amount_owed
FROM CUSTOMER c
JOIN ADDRESS a
    ON c.address_id = a.address_id
JOIN INVOICE i
    ON c.customer_id = i.customer_id
LEFT JOIN (
    SELECT invoice_id, SUM(amount) AS total_paid
    FROM PAYMENT
    WHERE invoice_id IS NOT NULL
    GROUP BY invoice_id
) p
    ON i.invoice_id = p.invoice_id
WHERE i.billing_date >= '2026-10-01'
AND i.billing_date < '2026-11-01'
ORDER BY c.customer_id;

-- Query 9: Monthly shipping charges by service type
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    sv.service_name,
    COUNT(p.package_id) AS total_packages,
    SUM(p.shipping_charge) AS total_charges
FROM CUSTOMER c
JOIN SHIPMENT s
    ON c.customer_id = s.customer_id
JOIN PACKAGE p
    ON s.shipment_id = p.shipment_id
JOIN SERVICE sv
    ON p.service_id = sv.service_id
WHERE s.ship_date >= '2026-10-01'
AND s.ship_date < '2026-11-01'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    sv.service_id,
    sv.service_name
ORDER BY c.customer_id, sv.service_name;

-- Query 10: Itemized monthly shipping bill
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    s.shipment_id,
    s.ship_date,
    s.recipient_name,
    s.billing_type,
    COUNT(p.package_id) AS total_packages,
    s.total_cost AS shipment_charge
FROM CUSTOMER c
JOIN SHIPMENT s
    ON c.customer_id = s.customer_id
JOIN PACKAGE p
    ON s.shipment_id = p.shipment_id
WHERE s.ship_date >= '2026-10-01'
AND s.ship_date < '2026-11-01'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    s.shipment_id,
    s.ship_date,
    s.recipient_name,
    s.billing_type,
    s.total_cost
ORDER BY c.customer_id, s.ship_date;