-------------------------- FOR OWNER --------------------------
SELECT fn_get_workorder_time_spent(1);

SELECT fn_avg_time_spent_by_employee(1);

SELECT fn_count_work_done_by_employee(1);
SELECT fn_count_work_done_by_employee(2);

SELECT fn_count_work_done_by_employee_month(1, 2025, 1);
SELECT fn_count_work_done_by_employee_month(2, 2025, 1);

SELECT fn_total_revenue();
SELECT fn_total_cost();
SELECT fn_total_profit();

SELECT fn_revenue_per_month(2025, 1);
SELECT fn_cost_per_month(2025,1);
SELECT fn_profit_per_month(2025,1);

-------------------------- FOR EMPLOYEE --------------------------

SELECT * FROM fn_get_tasks_for_employee(1);

SELECT * FROM fn_get_pending_tasks(1);

SELECT * FROM fn_get_completed_tasks(1);

SELECT fn_update_work_status(3, TRUE);

-------------------------- FOR CUSTOMER --------------------------

SELECT fn__order_total_price_by(2);

SELECT * FROM fn_get_item_detail(1);

SELECT * FROM fn_get_items_by_flower_id(1);

SELECT * FROM fn_get_cart_items(10);

-------------------------- TRIGGER EXAMPLES --------------------------

SELECT total_price FROM "order" WHERE order_id = 1;
INSERT INTO order_item VALUES (1, 6, 1);
SELECT total_price FROM "order" WHERE order_id = 1;

SELECT datetime_completed FROM work_order WHERE workorder_id = 3;

UPDATE work_order SET status = TRUE WHERE workorder_id = 3;
SELECT datetime_completed FROM work_order WHERE workorder_id = 3;



