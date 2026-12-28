show databases;

-- bikin tabel
create table products (
	product_id INT GENERATED ALWAYS AS IDENTITY primary key,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2),
    stock_quantity INT
);

select * from products;

show tables from techcorp;

create table customer(
	customer_id INT GENERATED ALWAYS AS IDENTITY primary key,
    first_name VARCHAR(50) NOT NULL,
    last_name varchar(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(20),
    address VARCHAR(200)
);

create table orders(
	order_id INT GENERATED ALWAYS AS IDENTITY primary key,
    customer_id INT,
    order_date DATE,
    total_amount decimal(10,2),
    FOREIGN KEY (customer_id) references customer(customer_id)
);

create table order_details(
	order_detail_id INT GENERATED ALWAYS AS IDENTITY primary key,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id)
);

select * from order_details;

create table employee (
	employee_id INT GENERATED ALWAYS AS IDENTITY primary key,
	first_name VARCHAR(50),
    last_name varchar(50) NOT NULL,
    email VARCHAR(50) UNIQUE,
    phone VARCHAR(20),
	hire_date DATE,
	department VARCHAR(50)
);

create table support_tickets (
	ticket_id INT GENERATED ALWAYS AS IDENTITY primary key,
	customer_id INT,
	employee_id INT,
	issue TEXT,
	status VARCHAR(20),
	created_at TIMESTAMP,
	resolved_at TIMESTAMP,
	foreign key (customer_id) references customer(customer_id),
	foreign key (employee_id) references employee(employee_id)
);

ALTER TABLE products ADD COLUMN discount DECIMAL(5,2) DEFAULT 0;
