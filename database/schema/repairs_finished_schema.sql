CREATE TABLE repairs_finished (
  service_sequence INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  ticket_id INT UNSIGNED NOT NULL,
  customer_id INT UNSIGNED,
  item_id INT NOT NULL,
  admission_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  finished_date DATE,
  device_type VARCHAR(50) NOT NULL,
  device_model VARCHAR(50) NOT NULL,
  device_status ENUM('Queued', 'Repairing', 'Repaired', 'On Hold', 'Witheld', 'Unrepairable') NOT NULL,
  employee_first_name VARCHAR(50) NOT NULL, 
  employee_last_name VARCHAR(50) NOT NULL,
  quantity_used INT,
  FOREIGN KEY (ticket_id) REFERENCES payments(ticket_id),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (item_id) REFERENCES inventory(item_id),
  FOREIGN KEY (admission_date) REFERENCES customers(admission_date),
  FOREIGN KEY (device_type) REFERENCES devices(device_type),
  FOREIGN KEY (device_model) REFERENCES devices(device_model),
  FOREIGN KEY (device_status) REFERENCES devices(device_status),
  FOREIGN KEY (employee_first_name) REFERENCES employees(employee_first_name),
  FOREIGN KEY (employee_last_name) REFERENCES employees(employee_last_name)
) AUTO_INCREMENT = 1000;

ALTER TABLE repairs_finished
DROP COLUMN quantity_used;