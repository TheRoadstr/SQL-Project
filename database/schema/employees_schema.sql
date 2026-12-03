CREATE TABLE employees (
  employee_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  employee_number VARCHAR(20),
  date_hired DATE,
  departments VARCHAR(100),
  scheduled_entry TIME NOT NULL DEFAULT '08:00:00'
) AUTO_INCREMENT = 100;