INSERT INTO attendance (attendance_date, employee_id, time_in, time_out, status)
VALUES
  ('2014-06-07', 100, '07:34:12', '16:00:00', 'Present'),
  ('2014-06-07', 101, '07:56:43', '16:00:00', 'Present'),
  ('2014-06-07', 102, '08:02:23', '16:00:01', 'Late');

-- Today's attendance for the Computer Repair Shop
SELECT
    e.employee_first_name AS first_name,
    e.employee_last_name AS last_name,
    a.time_in,
    a.time_out,
    a.status
FROM attendance a
JOIN employees e ON a.employee_id = e.employee_id
WHERE a.attendance_date = CURDATE();
