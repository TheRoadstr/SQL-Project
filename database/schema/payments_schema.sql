CREATE TABLE payments (
  payment_id INT PRIMARY KEY,
  ticket_id INT NOT NULL,
  amount INT,
  payment_method char(20),
  payment_date DATE
);