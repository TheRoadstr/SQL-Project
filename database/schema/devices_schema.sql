CREATE TABLE devices (
    device_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT UNSIGNED NOT NULL,
    device_type VARCHAR(50) NOT NULL,
    device_model VARCHAR(50) NOT NULL,
	device_name VARCHAR(50) NOT NULL,
    device_status ENUM('Queued', 'Repairing', 'Repaired', 'On Hold', 'Witheld', 'Unrepairable') DEFAULT 'Queued',
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
) AUTO_INCREMENT = 1000;

ALTER TABLE devices
DROP COLUMN device_name;