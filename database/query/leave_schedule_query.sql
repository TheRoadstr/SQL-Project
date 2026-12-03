INSERT INTO leave_schedule (
employee_id,
leave_status,
leave_date
)
VALUES
    (100, NULL, NULL),
    (101, 'Vacation', '2026-12-03'),
    (102, 'Sick', CURDATE());
