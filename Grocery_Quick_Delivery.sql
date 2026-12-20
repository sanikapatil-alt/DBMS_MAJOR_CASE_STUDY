
-- ============================================
-- CASE STUDY 12
-- GROCERY QUICK DELIVERY APP
-- DATABASE: PostgreSQL
-- ============================================

-- 1. CUSTOMERS TABLE

CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) UNIQUE,
    address TEXT NOT NULL,
    city VARCHAR(50) NOT NULL
);

-- 2. CATEGORIES TABLE

CREATE TABLE Categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT
);

-- 3. DELIVERY PARTNERS TABLE

CREATE TABLE Delivery_Partners (
    partner_id SERIAL PRIMARY KEY,
    partner_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE,
    vehicle_number VARCHAR(20) UNIQUE
);

-- 4. PRODUCTS TABLE

CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    price NUMERIC(10,2) NOT NULL
        CHECK (price > 0),
    stock_quantity INT NOT NULL
        CHECK (stock_quantity >= 0),
    unit VARCHAR(30) NOT NULL,

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);

-- 5. ORDERS TABLE

CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    partner_id INT,
    order_date TIMESTAMP NOT NULL
        DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(10,2) NOT NULL
        CHECK (total_amount >= 0),
    order_status VARCHAR(30) NOT NULL
        CHECK (order_status IN (
            'Pending',
            'Confirmed',
            'Packed',
            'Out for Delivery',
            'Delivered',
            'Cancelled'
        )),

    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),

    FOREIGN KEY (partner_id)
    REFERENCES Delivery_Partners(partner_id)
);

-- 6. ORDER ITEMS TABLE

CREATE TABLE Order_Items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL
        CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL
        CHECK (unit_price > 0),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id),

    FOREIGN KEY (product_id)
    REFERENCES Products(product_id),

    UNIQUE (order_id, product_id)
);

-- 7. PAYMENTS TABLE

CREATE TABLE Payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT UNIQUE NOT NULL,
    payment_date TIMESTAMP
        DEFAULT CURRENT_TIMESTAMP,

    payment_method VARCHAR(30) NOT NULL
        CHECK (payment_method IN (
            'UPI',
            'Card',
            'Cash on Delivery',
            'Net Banking'
        )),

    payment_status VARCHAR(30) NOT NULL
        CHECK (payment_status IN (
            'Pending',
            'Successful',
            'Failed',
            'Refunded'
        )),

    amount NUMERIC(10,2) NOT NULL
        CHECK (amount >= 0),

    FOREIGN KEY (order_id)
    REFERENCES Orders(order_id)
);

-- END OF TABLE CREATION

-- INSERT DATA INTO CATEGORIES

INSERT INTO Categories (category_name, description)
VALUES
('Dairy', 'Milk and dairy products'),
('Bakery', 'Bread and bakery items'),
('Fruits', 'Fresh seasonal fruits'),
('Vegetables', 'Fresh vegetables'),
('Beverages', 'Drinks and juices');

-- INSERT DATA INTO CUSTOMERS

INSERT INTO Customers
(customer_name, email, phone, address, city)
VALUES
('Rahul Sharma', 'rahul@gmail.com', '9876543210', 'Sector 10', 'Navi Mumbai'),
('Priya Patil', 'priya@gmail.com', '9876543211', 'Sector 15', 'Thane'),
('Amit Verma', 'amit@gmail.com', '9876543212', 'Sector 5', 'Mumbai'),
('Sneha Shah', 'sneha@gmail.com', '9876543213', 'Sector 20', 'Navi Mumbai'),
('Neha Joshi', 'neha@gmail.com', '9876543214', 'Sector 7', 'Thane');

-- INSERT DATA INTO DELIVERY PARTNERS

INSERT INTO Delivery_Partners
(partner_name, phone, vehicle_number)
VALUES
('Rohan Kumar', '9000000001', 'MH01AB1234'),
('Vikas Singh', '9000000002', 'MH02CD2345'),
('Arjun Mehta', '9000000003', 'MH03EF3456'),
('Karan Patel', '9000000004', 'MH04GH4567'),
('Sahil Khan', '9000000005', 'MH05IJ5678');

-- INSERT DATA INTO PRODUCTS

INSERT INTO Products
(category_id, product_name, price, stock_quantity, unit)
VALUES
(1, 'Amul Milk', 30, 100, '500 ml'),
(1, 'Butter', 55, 50, '100 g'),
(2, 'Brown Bread', 40, 40, '400 g'),
(2, 'Croissant', 35, 30, 'Piece'),
(3, 'Apple', 120, 80, '1 kg'),
(3, 'Banana', 50, 100, '1 dozen'),
(4, 'Tomato', 30, 100, '1 kg'),
(4, 'Potato', 25, 150, '1 kg'),
(5, 'Orange Juice', 90, 40, '1 litre'),
(5, 'Cold Coffee', 60, 35, '250 ml');

-- INSERT DATA INTO ORDERS

INSERT INTO Orders
(customer_id, partner_id, total_amount, order_status)
VALUES
(1, 1, 115, 'Delivered'),
(2, 2, 170, 'Delivered'),
(3, 3, 180, 'Out for Delivery'),
(4, 4, 150, 'Packed'),
(5, 5, 120, 'Confirmed'),
(1, 2, 145, 'Delivered'),
(2, 3, 210, 'Pending'),
(3, 4, 95, 'Delivered');

-- INSERT DATA INTO ORDER ITEMS

INSERT INTO Order_Items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 30),
(1, 3, 1, 40),
(1, 6, 1, 50),
(2, 2, 2, 55),
(2, 4, 1, 35),
(2, 7, 1, 25),
(3, 5, 1, 120),
(3, 8, 2, 25),
(3, 9, 1, 90),
(4, 10, 1, 60),
(4, 3, 1, 40),
(5, 1, 2, 30),
(5, 6, 1, 50),
(6, 9, 1, 90),
(6, 7, 2, 30),
(7, 5, 1, 120),
(7, 2, 1, 55),
(8, 8, 1, 25),
(8, 10, 1, 60);

-- INSERT DATA INTO PAYMENTS

INSERT INTO Payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'UPI', 'Successful', 120),
(2, 'Card', 'Successful', 170),
(3, 'UPI', 'Pending', 180),
(4, 'Cash on Delivery', 'Pending', 150),
(5, 'Net Banking', 'Successful', 120),
(6, 'UPI', 'Successful', 150),
(7, 'Card', 'Pending', 210),
(8, 'Cash on Delivery', 'Successful', 85);


