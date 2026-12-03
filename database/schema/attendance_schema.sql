CREATE TABLE attendance (
    attendance_sequence INT PRIMARY KEY AUTO_INCREMENT,
    attendance_date DATE,
    employee_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    scheduled_time_in TIME NOT NULL DEFAULT '08:00:00',
    time_in TIME,
    time_out TIME,
    status ENUM('Present','Late','Absent','On Leave','Half Day') DEFAULT 'Present',
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id)
) AUTO_INCREMENT = 1000;
