DROP TABLE IF EXISTS work_order, payment, shopping_cart, "order", item, flower, employee, customer CASCADE;

CREATE TABLE "customer" (
  "customer_id" integer PRIMARY KEY,
  "fullname" varchar,
  "surname" varchar,
  "birthday" date,
  "phone_number" varchar,
  "email" varchar
);

CREATE TABLE "order" (
  "order_id" integer PRIMARY KEY,
  "customer_id" integer,
  "item_id" integer,
  "description" varchar,
  "order_date" date,
  "amount" integer
);

CREATE TABLE "employee" (
  "employee_id" integer PRIMARY KEY,
  "fullname" varchar,
  "surname" varchar,
  "birthday" date,
  "phone_number" varchar,
  "date_hired" date,
  "email" varchar,
  "address" varchar
);

CREATE TABLE "item" (
  "item_id" integer PRIMARY KEY,
  "name" varchar,
  "type" varchar,
  "price" decimal
);

CREATE TABLE "shopping_cart" (
  "cart_id" integer PRIMARY KEY,
  "order_id" integer,
  "total_price" decimal
);

CREATE TABLE "payment" (
  "payment_id" integer PRIMARY KEY,
  "cart_id" integer,
  "customer_id" integer,
  "method" varchar,
  "payment_status" bool
);

CREATE TABLE "work_order" (
  "workorder_id" integer PRIMARY KEY,
  "order_id" integer,
  "employee_id" integer,
  "status" varchar
);

CREATE TABLE "flower" (
  "flower_id" integer PRIMARY KEY,
  "name" varchar,
  "cost" decimal
);

CREATE TABLE item_flower (
  item_id   integer,
  flower_id integer,
  quantity  integer,
  PRIMARY KEY (item_id, flower_id)
);

ALTER TABLE "order"
  ADD FOREIGN KEY ("item_id") REFERENCES "item" ("item_id");

ALTER TABLE "shopping_cart"
  ADD FOREIGN KEY ("order_id") REFERENCES "order" ("order_id");

ALTER TABLE "payment"
  ADD FOREIGN KEY ("customer_id") REFERENCES "customer" ("customer_id");

ALTER TABLE "payment"
  ADD FOREIGN KEY ("cart_id") REFERENCES "shopping_cart" ("cart_id");

ALTER TABLE "order"
  ADD FOREIGN KEY ("customer_id") REFERENCES "customer" ("customer_id");

ALTER TABLE "work_order"
  ADD FOREIGN KEY ("order_id") REFERENCES "order" ("order_id");

ALTER TABLE "work_order"
  ADD FOREIGN KEY ("employee_id") REFERENCES "employee" ("employee_id");

ALTER TABLE "item_flower"
  ADD FOREIGN KEY ("item_id") REFERENCES "item" ("item_id");

ALTER TABLE "item_flower"
  ADD FOREIGN KEY ("flower_id") REFERENCES "flower" ("flower_id");

