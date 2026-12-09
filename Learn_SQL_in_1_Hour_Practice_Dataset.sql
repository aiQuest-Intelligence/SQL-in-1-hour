-- Learn SQL in 1 Hour · practice database (SQL Server / T-SQL)
-- Paste this into the left panel of db<>fiddle (choose SQL Server) and click Run.

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name        VARCHAR(50) NOT NULL,
    city        VARCHAR(50),
    country     VARCHAR(50),
    email       VARCHAR(100),
    signup_date DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name       VARCHAR(50) NOT NULL,
    category   VARCHAR(30),
    price      INT
);

CREATE TABLE orders (
    order_id    INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date  DATE,
    status      VARCHAR(20)
);

CREATE TABLE order_items (
    order_id   INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity   INT,
    PRIMARY KEY (order_id, product_id)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    name        VARCHAR(50),
    manager_id  INT REFERENCES employees(employee_id),
    department  VARCHAR(30),
    salary      INT
);

INSERT INTO customers VALUES
(1, 'Aisha Khan',   'Dhaka',  'Bangladesh', 'aisha@mail.com',  '2024-01-15'),
(2, 'Ben Miller',   'Berlin', 'Germany',    NULL,              '2024-02-03'),
(3, 'Carla Diaz',   'Madrid', 'Spain',      'carla@mail.com',  '2024-03-22'),
(4, 'David Chen',   'Berlin', 'Germany',    'david@mail.com',  '2024-05-10'),
(5, 'Emma Rossi',   'Rome',   'Italy',      NULL,              '2024-07-01'),
(6, 'Farhan Ahmed', 'Dhaka',  'Bangladesh', 'farhan@mail.com', '2024-08-19');

INSERT INTO products VALUES
(1, 'Laptop',     'Electronics', 900),
(2, 'Headphones', 'Electronics', 120),
(3, 'Desk Chair', 'Furniture',   250),
(4, 'Coffee Mug', 'Kitchen',      15),
(5, 'Monitor',    'Electronics', 300),
(6, 'Bookshelf',  'Furniture',   180),
(7, 'Desk Lamp',  'Furniture',    45);

INSERT INTO orders VALUES
(101, 1, '2024-09-01', 'Delivered'),
(102, 2, '2024-09-03', 'Delivered'),
(103, 1, '2024-09-10', 'Shipped'),
(104, 3, '2024-09-12', 'Delivered'),
(105, 4, '2024-09-15', 'Cancelled'),
(106, 6, '2024-09-20', 'Delivered'),
(107, 2, '2024-10-02', 'Shipped'),
(108, 1, '2024-10-05', 'Delivered');

INSERT INTO order_items VALUES
(101, 1, 1), (101, 4, 2),
(102, 2, 1),
(103, 5, 2),
(104, 3, 1), (104, 6, 1),
(105, 2, 2),
(106, 1, 1), (106, 2, 1),
(107, 4, 4),
(108, 3, 2);

INSERT INTO employees VALUES
(1, 'Sara',  NULL, 'Management',  9000),
(2, 'Tom',   1,    'Engineering', 7000),
(3, 'Lina',  1,    'Sales',       6500),
(4, 'Omar',  2,    'Engineering', 5500),
(5, 'Mia',   2,    'Engineering', 5500),
(6, 'Raj',   3,    'Sales',       4800);
