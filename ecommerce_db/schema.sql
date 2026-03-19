CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password TEXT,
    role VARCHAR(20) DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    description TEXT,
    price NUMERIC(10,2),
    attributes JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products(product_id),
    stock INT
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    total_amount NUMERIC(10,2),
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT,
    price NUMERIC(10,2)
);
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_method VARCHAR(50),
    payment_status VARCHAR(20),
    amount NUMERIC(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (name, email, password)
VALUES ('John Doe', 'john@example.com', '123456');

INSERT INTO products (name, description, price, attributes)
VALUES 
('Phone', 'Smartphone', 20000, '{"brand":"Samsung","RAM":"8GB"}'),
('Shirt', 'Cotton Shirt', 1000, '{"size":"L","color":"Red"}');

INSERT INTO inventory (product_id, stock)
VALUES (1, 50), (2, 100);
SELECT * FROM products
WHERE attributes->>'RAM' = '8GB';
-- Create Order
INSERT INTO orders (user_id, total_amount)
VALUES (1, 21000);

-- Add Order Items
INSERT INTO order_items (order_id, product_id, quantity, price)
VALUES 
(1, 1, 1, 20000),
(1, 2, 1, 1000);

-- Add Payment
INSERT INTO payments (order_id, payment_method, payment_status, amount)
VALUES (1, 'UPI', 'completed', 21000);
SELECT * FROM orders;
SELECT * FROM order_items;
SELECT * FROM payments;
