CREATE TABLE employees (
  employee_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  employee_first_name VARCHAR(50) NOT NULL, 
  employee_last_name VARCHAR(50) NOT NULL,
  scheduled_entry TIME
) AUTO_INCREMENT = 100;