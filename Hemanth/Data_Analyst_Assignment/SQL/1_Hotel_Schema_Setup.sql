create database hemanth;
use hemanth;

/*Table creations*/

create table users(
	user_id varchar(50),
    name varchar(50),
    phone_number int,
    mail_id varchar(20),
    billing_address varchar(100)
);

create table bookings(
booking_id varchar(50),
booking_date datetime,
room_no varchar(20),
user_id varchar(25)
);

create table booking_commercials (
id varchar(50),
booking_id varchar(50),
bill_id varchar(50),
bill_date datetime,
item_id varchar(50),
item_quantity int
);

create table items(
item_id varchar(50),
item_name varchar(50),
item_rate int

);


/*Adding Primary keys and forigen keys*/

-- Adding Primary Keys

ALTER TABLE users 
ADD PRIMARY KEY (user_id);

ALTER TABLE bookings 
ADD PRIMARY KEY (booking_id);

ALTER TABLE booking_commercials 
ADD PRIMARY KEY (id);

ALTER TABLE items 
ADD PRIMARY KEY (item_id);


-- Adding Forigen keys


ALTER TABLE bookings 
ADD CONSTRAINT fk_bookings_users
FOREIGN KEY (user_id) REFERENCES users(user_id);


ALTER TABLE booking_commercials  
ADD CONSTRAINT fk_booking_commercial_booking_id
FOREIGN KEY (booking_id) REFERENCES bookings(booking_id);

ALTER TABLE booking_commercials  
ADD CONSTRAINT fk_booking_commercial_item_id
FOREIGN KEY (item_id) REFERENCES items(item_id);



/* Inserting data*/

-- Inserting data into users table

INSERT INTO users (user_id, name, phone_number, mail_id, billing_address) VALUES
('21wrcxuy-67erfn', 'John Doe', '9797979797', 'john.doe@example.com', 'XX, Street Y, ABC City'),
('9skd83md-12abf3', 'Alice Johnson', '9876543210', 'alice.j@example.com', '12, Lake View Road, Delhi'),
('kq92mdla-712kdo', 'Robert Smith', '9123456789', 'robert.smith@example.com', '45, Hill Street, Mumbai'),
('hs92kdie-98sks1', 'Priya Varma', '9988776655', 'priya.varma@example.com', '78, Lotus Colony, Hyderabad'),
('ab82jdie-11msk9', 'David Brown', '9012345678', 'david.brown@example.com', '33, River Park, Bengaluru');

-- Inserting data into bookings table

INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-12g5h-23kd', '2021-10-05 12:15:30', 'rm-a12b-cd45', '9skd83md-12abf3'),
('bk-45k2d-78jd', '2021-11-15 18:45:10', 'rm-bc23-de56', 'kq92mdla-712kdo'),
('bk-78j3d-09lk', '2021-12-01 09:30:00', 'rm-cd34-ef78', 'hs92kdie-98sks1'),
('bk-34l9k-12mn', '2021-09-28 21:50:15', 'rm-de45-fg89', 'ab82jdie-11msk9');

-- Inserting data into items table

INSERT INTO items (item_id, item_name, item_rate) VALUES
('itm-a9e8-q8fu', 'Tawa Paratha', 18.00),
('itm-a07vh-aer8', 'Mix Veg', 89.00),
('itm-w978-23u4', 'Paneer Butter Masala', 120.00),
('itm-x123-45yz', 'Dal Makhani', 75.00),
('itm-lmn9-78op', 'Chole Bhature', 60.00);


-- Inserting data into booking_commercials table
INSERT INTO booking_commercials (id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu', 3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4', 'bk-12g5h-23kd', 'bl-34qhd-r7h8', '2021-10-05 12:05:37', 'itm-w978-23u4', 0.5),
('34qj-k3q4h-q34k', 'bk-45k2d-78jd', 'bl-87kdj-45hf', '2021-11-15 14:10:22', 'itm-a9e8-q8fu', 2),
('98dj-k3f9q-1kld', 'bk-78j3d-09lk', 'bl-12kdj-78hf', '2021-12-01 10:20:30', 'itm-a07vh-aer8', 1);

