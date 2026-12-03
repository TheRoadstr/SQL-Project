CREATE TABLE payments (
  payment_id int PRIMARY KEY,
  amount int,
  method VARCHAR(20),
  payment_date DATE,
  ticket_number INT
);