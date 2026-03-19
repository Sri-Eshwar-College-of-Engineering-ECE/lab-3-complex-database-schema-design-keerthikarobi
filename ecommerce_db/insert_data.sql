INSERT INTO users (name, email, password)
VALUES ('John Doe', 'john@example.com', '123456');

INSERT INTO products (name, description, price, attributes)
VALUES 
('Phone', 'Smartphone', 20000, '{"brand":"Samsung","RAM":"8GB"}'),
('Shirt', 'Cotton Shirt', 1000, '{"size":"L","color":"Red"}');

INSERT INTO inventory (product_id, stock)
VALUES (1, 50), (2, 100);
INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES 
(1, 1, 1, 20000),
(1, 2, 1, 1000);

-- Add Payment
INSERT INTO payments (order_id, payment_method, payment_status, amount)
VALUES (1, 'UPI', 'completed', 21000);
INSERT INTO orders (user_id, total_amount)
VALUES (1, 21000);