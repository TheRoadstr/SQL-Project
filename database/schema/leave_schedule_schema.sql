CREATE TABLE leave_schedule(
    leave_status ENUM('Vacation', 'Sick', 'Emergency'),
    leave_date DATE NOT NULL,
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id)
)
