-- FarmFresh PostgreSQL Schema

-- Drop tables if they exist to start fresh
DROP TABLE IF EXISTS reviews CASCADE;
DROP TABLE IF EXISTS payments CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS cart CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS farmers CASCADE;
DROP TABLE IF EXISTS buyers CASCADE;
DROP TABLE IF EXISTS messages CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- 1. Users Table
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) NOT NULL -- 'buyer' or 'farmer'
);

-- 2. Buyers Table
CREATE TABLE buyers (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(255),
    user_id INT UNIQUE REFERENCES users(id) ON DELETE CASCADE
);

-- 3. Farmers Table
CREATE TABLE farmers (
    id SERIAL PRIMARY KEY,
    farm_name VARCHAR(255),
    location VARCHAR(255),
    experience VARCHAR(255),
    user_id INT UNIQUE REFERENCES users(id) ON DELETE CASCADE
);

-- 4. Products Table
CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DOUBLE PRECISION NOT NULL,
    quantity INT NOT NULL,
    image_url VARCHAR(1000),
    description TEXT,
    farmer_id INT REFERENCES farmers(id) ON DELETE CASCADE
);

-- 5. Cart Table
CREATE TABLE cart (
    id SERIAL PRIMARY KEY,
    quantity INT NOT NULL,
    buyer_id INT REFERENCES buyers(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE CASCADE
);

-- 6. Orders Table
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    quantity INT NOT NULL,
    total_price DOUBLE PRECISION NOT NULL,
    status VARCHAR(50) NOT NULL, -- 'Pending', 'Dispatched', 'Delivered', 'Cancelled'
    buyer_id INT REFERENCES buyers(id) ON DELETE CASCADE,
    product_id INT REFERENCES products(id) ON DELETE CASCADE
);

-- 7. Payments Table
CREATE TABLE payments (
    id SERIAL PRIMARY KEY,
    amount DOUBLE PRECISION NOT NULL,
    payment_method VARCHAR(100),
    payment_status VARCHAR(50), -- 'Pending', 'Success', 'Failed'
    order_id INT UNIQUE REFERENCES orders(id) ON DELETE CASCADE
);

-- 8. Reviews Table
CREATE TABLE reviews (
    id SERIAL PRIMARY KEY,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    product_id INT REFERENCES products(id) ON DELETE CASCADE,
    buyer_id INT REFERENCES buyers(id) ON DELETE CASCADE
);

-- 9. Messages Table
CREATE TABLE messages (
    id SERIAL PRIMARY KEY,
    message TEXT NOT NULL,
    sent_date VARCHAR(100),
    sender_id INT REFERENCES users(id) ON DELETE CASCADE,
    receiver_id INT REFERENCES users(id) ON DELETE CASCADE
);

-- Insert Some Initial Seed Data (Optional, but highly helpful for premium looks)
-- Create standard accounts: 
-- 1. Farmer: Ramesh Kumar (ramesh@gmail.com / 123456)
-- 2. Buyer: Grocer Corp (grocer@gmail.com / 123456)
INSERT INTO users (name, email, password, role) VALUES 
('Ramesh Kumar', 'ramesh@gmail.com', '123456', 'farmer'),
('Grocer Corp', 'grocer@gmail.com', '123456', 'buyer');

INSERT INTO farmers (farm_name, location, experience, user_id) VALUES 
('Green Valley Organic Farm', 'Nashik, Maharashtra', '12 Years', 1);

INSERT INTO buyers (company_name, user_id) VALUES 
('Grocer Corp Retail', 2);

INSERT INTO products (product_name, category, price, quantity, image_url, description, farmer_id) VALUES 
('Organic Red Tomatoes', 'Vegetables', 35.0, 150, 'https://images.unsplash.com/photo-1595855759920-86582396756a?auto=format&fit=crop&q=80&w=600', 'Grown using 100% natural manure, rich in lycopene and harvested daily.', 1),
('Fresh Golden Onions', 'Vegetables', 28.0, 300, 'https://images.unsplash.com/photo-1508747703725-719777637510?auto=format&fit=crop&q=80&w=600', 'Perfectly cured, sweet and storage-stable red onions from the fields of Nashik.', 1),
('Premium Wheat Grains', 'Grains', 32.0, 500, 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?auto=format&fit=crop&q=80&w=600', 'Sharbati premium wheat grains, cleaned and ready for milling into high-quality flour.', 1),
('Alphonso Mangoes', 'Fruits', 450.0, 50, 'https://images.unsplash.com/photo-1553279768-865429fa0078?auto=format&fit=crop&q=80&w=600', 'Rich, creamy, tender textured Alphonso mangoes direct from Konkan orchards.', 1);
