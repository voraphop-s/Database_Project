DROP TABLE IF EXISTS work_order, payment, order_item, item_flower, "order", item, flower, employee, customer CASCADE;

CREATE TABLE customer (
  customer_id   INTEGER PRIMARY KEY,
  fullname      VARCHAR,
  surname       VARCHAR,
  birthday      DATE,
  phone_number  VARCHAR,
  email         VARCHAR
);

CREATE TABLE "order" (
  order_id     INTEGER PRIMARY KEY,
  customer_id  INTEGER,
  order_date   DATE,
  total_price  DECIMAL,
  FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE employee (
  employee_id   INTEGER PRIMARY KEY,
  fullname      VARCHAR,
  surname       VARCHAR,
  birthday      DATE,
  phone_number  VARCHAR,
  date_hired    DATE,
  email         VARCHAR,
  address       VARCHAR
);

CREATE TABLE item (
  item_id   INTEGER PRIMARY KEY,
  name      VARCHAR,
  type      VARCHAR,
  price     DECIMAL
);

CREATE TABLE flower (
  flower_id INTEGER PRIMARY KEY,
  name      VARCHAR,
  cost      DECIMAL
);

CREATE TABLE item_flower (
  item_id    INTEGER,
  flower_id  INTEGER,
  quantity   INTEGER,
  PRIMARY KEY (item_id, flower_id),
  FOREIGN KEY (item_id) REFERENCES item(item_id),
  FOREIGN KEY (flower_id) REFERENCES flower(flower_id)
);

CREATE TABLE order_item (
  order_id    INTEGER,
  item_id     INTEGER,
  quantity    INTEGER,
  PRIMARY KEY (order_id, item_id),
  FOREIGN KEY (order_id) REFERENCES "order"(order_id),
  FOREIGN KEY (item_id) REFERENCES item(item_id)
);

CREATE TABLE payment (
  payment_id     INTEGER PRIMARY KEY,
  order_id       INTEGER,
  method         VARCHAR,
  payment_status BOOLEAN,
  FOREIGN KEY (order_id) REFERENCES "order"(order_id)
);

CREATE TABLE work_order (
  workorder_id       INTEGER PRIMARY KEY,
  order_id           INTEGER,
  employee_id        INTEGER,
  status             BOOLEAN DEFAULT FALSE,
  created_at         TIMESTAMP DEFAULT NOW(),
  datetime_completed TIMESTAMP DEFAULT NULL,
  FOREIGN KEY (order_id) REFERENCES "order"(order_id),
  FOREIGN KEY (employee_id) REFERENCES employee(employee_id)
);
