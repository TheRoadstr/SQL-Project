CREATE TABLE repairs_finished (
  service_seq INT AUTO_INCREMENT PRIMARY KEY,
  admission_date DATE DEFAULT (CURRENT_DATE),
  device_type VARCHAR(50) NOT NULL,
  customer_id INT UNSIGNED NOT NULL,
  employee_id INT UNSIGNED,
  device_status VARCHAR(50) NOT NULL,
  date_finished DATE,
  item_id INT,
  quantity_used INT,
  ticket_number INT NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (item_id) REFERENCES inventory(item_id),
  FOREIGN KEY (ticket_number) REFERENCES payments(ticket_number)
) AUTO_INCREMENT = 1000;

ALTER TABLE repairs_finished
DROP COLUMN device_type,
DROP COLUMN device_status;
