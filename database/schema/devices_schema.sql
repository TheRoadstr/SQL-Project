CREATE TABLE devices (
  device_id INT AUTO_INCREMENT PRIMARY KEY,
  device_type VARCHAR(50) NOT NULL,
  device_model VARCHAR(50) NOT NULL,
  device_name VARCHAR(50) NOT NULL,
  device_status ENUM('on_queue','repairing','repaired') NOT NULL
) AUTO_INCREMENT = 1000;