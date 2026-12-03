INSERT INTO employees (employee_id, first_name, last_name, employee_number, date_hired, departments, scheduled_entry)
VALUES
  (100, 'Nathan', 'Yahu', '09696967420', '2014-06-07', 'technician', '08:00:00'),
  (101, 'Yurinari', 'Thrackt', '09345678900', '2018-08-25', 'front_desk', '08:00:00'),
  (102, 'Emma', 'Gerni', '09676767676', '2015-04-20', 'stock_clerk', '08:00:00');

SELECT
  employee_id,
  CONCAT(first_name, ' ', last_name) AS employee_full_name,
  employee_number,
  date_hired,
  departments,
  scheduled_entry
FROM employees;