USE package_delivery;

-- Validate shipment costs against package charges
SELECT
    s.shipment_id,
    s.total_cost,
    SUM(p.shipping_charge) AS calculated_cost,
    s.total_cost - SUM(p.shipping_charge) AS difference
FROM SHIPMENT s
JOIN PACKAGE p
    ON s.shipment_id = p.shipment_id
GROUP BY s.shipment_id, s.total_cost
HAVING s.total_cost <> SUM(p.shipping_charge);

-- Validate invoice totals against invoice lines
SELECT
    i.invoice_id,
    i.total_amount,
    SUM(il.charge_amount) AS calculated_total,
    i.total_amount - SUM(il.charge_amount) AS difference
FROM INVOICE i
JOIN INVOICE_LINE il
    ON i.invoice_id = il.invoice_id
GROUP BY i.invoice_id, i.total_amount
HAVING i.total_amount <> SUM(il.charge_amount);

-- Check for destroyed packages marked as delivered
SELECT DISTINCT
    p.package_id,
    p.tracking_number,
    t.status,
    d.delivery_time
FROM PACKAGE p
JOIN TRACKING_EVENT t
    ON p.package_id = t.package_id
JOIN DELIVERY d
    ON p.package_id = d.package_id
WHERE t.status = 'Destroyed';

