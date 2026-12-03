INSERT INTO repairs_finished (admission_date, customer_id, date_finished, item_id, quantity_used)
VALUES
  ('2026-10-26', 67, NULL, 30, 2),
  ('2026-11-02', 68, NULL, 40, 1),
  ('2026-11-02', 69, '2026-11-05', 20, 1),
  ('2026-11-05', 70, '2026-11-10', 60, 1);

SELECT
    t.ticket_number,
    e.service_seq,
    e.admission_date,
    d.device_type,
    CONCAT(f.employee_first_name, ' ', f.employee_last_name),
    d.device_model,
    d.device_status,
    e.customer_id,
    i.item_name AS part_used,
    e.quantity_used,
    e.date_finished
FROM repairs_finished e
JOIN devices d ON e.service_seq = d.device_id
LEFT JOIN inventory i ON e.item_id = i.item_id
JOIN payments t ON e.ticket_number = t.ticket_number
JOIN employees f ON f.employee_id = e.employee_id;
