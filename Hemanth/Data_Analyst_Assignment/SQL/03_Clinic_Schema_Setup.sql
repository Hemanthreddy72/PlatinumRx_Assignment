use hemanth;
/*Table creations*/
CREATE TABLE clinics (
    cid VARCHAR(20) PRIMARY KEY,
    clinic_name VARCHAR(100) NOT NULL,
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE customer (
    uid VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    mobile VARCHAR(15)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(30) PRIMARY KEY,
    uid VARCHAR(20),
    cid VARCHAR(20),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),

    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(30) PRIMARY KEY,
    cid VARCHAR(20),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,

    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


/* Inserting data*/

INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('cnc-0100001', 'XYZ clinic', 'lorem', 'ipsum', 'dolor'),
('cnc-0100002', 'ABC Health Center', 'amet', 'consectetur', 'india'),
('cnc-0100003', 'WellCare Clinic', 'dolorem', 'utopia', 'india');

INSERT INTO customer (uid, name, mobile) VALUES
('bk-09f3e-95hj', 'Jon Doe', '9785642130'),
('bk-19a2x-78kl', 'Mary Jane', '9874532198'),
('bk-55b9q-42mn', 'Rahul Verma', '9032148756');

INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('ord-00100-00100', 'bk-09f3e-95hj', 'cnc-0100001', 24999, '2021-09-23 12:03:22', 'sodat'),
('ord-00100-00101', 'bk-19a2x-78kl', 'cnc-0100002', 18999, '2021-10-01 10:14:55', 'online'),
('ord-00100-00102', 'bk-55b9q-42mn', 'cnc-0100003', 29999, '2021-10-05 09:22:11', 'offline');

INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('exp-0100-00100', 'cnc-0100001', 'first-aid supplies', 557, '2021-09-23 07:36:48'),
('exp-0100-00101', 'cnc-0100002', 'cleaning materials', 320, '2021-09-28 11:10:20'),
('exp-0100-00102', 'cnc-0100003', 'equipment maintenance', 1450, '2021-10-02 14:44:31');



