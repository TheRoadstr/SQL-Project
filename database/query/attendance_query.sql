INSERT INTO attendance (attendance_date, employee_id, time_in, time_out)
VALUES
  (CURDATE(), 100, '07:34:12', '16:00:00'),
  (CURDATE(), 101, '07:56:43', '16:00:00'),
  (CURDATE(), 102, '08:02:23', '16:00:01');

-- Today's attendance for the Computer Repair Shop
UPDATE attendance
SET status = CASE
    WHEN time_in IS NULL THEN 'Absent'
    WHEN time_in <= scheduled_time_in THEN 'Present'
    ELSE 'Late'
END;

SELECT
    CONCAT(e.employee_first_name, ' ', e.employee_last_name) AS employee_full_name,
    a.scheduled_time_in AS scheduled_time_in,
    a.time_in,
    a.time_out,
    a.status
FROM attendance a
JOIN employees e ON a.employee_id = e.employee_id;
