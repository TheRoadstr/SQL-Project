CREATE TABLE customers (
  customer_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  phone_number VARCHAR(20),
  email_address VARCHAR(100),
  address VARCHAR(150),
  admission_date DATE DEFAULT (CURRENT_DATE)
) AUTO_INCREMENT = 67;