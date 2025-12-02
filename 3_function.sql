-- FUNCTIONS: Calculate Total Price by order_id
CREATE OR REPLACE FUNCTION fn__order_total_price_by(p_order_id INT)
RETURNS DECIMAL AS $$
DECLARE
    v_total DECIMAL;
BEGIN
    SELECT SUM(oi.quantity * i.price)
    INTO v_total
    FROM order_item AS oi
    JOIN item AS i ON oi.item_id = i.item_id
    WHERE oi.order_id = p_order_id;

    RETURN v_total;
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate Total time spent by workorder_id
CREATE OR REPLACE FUNCTION fn_get_workorder_time_spent(p_workorder_id INT)
RETURNS INTERVAL AS $$
DECLARE
    v_created_at TIMESTAMP;
    v_datetime_completed TIMESTAMP;
BEGIN
    SELECT created_at, datetime_completed
    INTO v_created_at, v_datetime_completed
    FROM work_order
    WHERE workorder_id = p_workorder_id;

    IF v_datetime_completed IS NULL THEN
        RETURN NULL;
    END IF;

    RETURN v_datetime_completed - v_created_at;
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate average time spent by employee
CREATE OR REPLACE FUNCTION fn_avg_time_spent_by_employee(p_employee_id INT)
RETURNS INTERVAL AS $$
DECLARE
    v_avg INTERVAL;
BEGIN
    SELECT AVG(w.datetime_completed - w.created_at)
    INTO v_avg
    FROM work_order w
    WHERE w.employee_id = p_employee_id
      AND w.datetime_completed IS NOT NULL;

    RETURN v_avg;
END;
$$ LANGUAGE plpgsql;


-- FUNCTIONS: Calculate total work done by employee
CREATE OR REPLACE FUNCTION fn_count_work_done_by_employee(p_employee_id INT)
RETURNS INT AS $$
DECLARE
    v_count INT;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM work_order
    WHERE employee_id = p_employee_id
      AND status = TRUE;

    RETURN v_count;
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate paticular month work done by employee 
CREATE OR REPLACE FUNCTION fn_count_work_done_by_employee_month(
    p_employee_id INT,
    p_year INT,
    p_month INT
)
RETURNS INT AS $$
DECLARE
    v_count INT;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM work_order
    WHERE employee_id = p_employee_id
      AND status = TRUE
      AND EXTRACT(YEAR FROM datetime_completed) = p_year
      AND EXTRACT(MONTH FROM datetime_completed) = p_month;

    RETURN v_count;
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate total revenue
RETURNS DECIMAL AS $$
DECLARE
    v_revenue DECIMAL;
BEGIN
    SELECT SUM(total_price)
    INTO v_revenue
    FROM "order";

    RETURN COALESCE(v_revenue, 0);
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate total cost
CREATE OR REPLACE FUNCTION fn_total_cost()
RETURNS DECIMAL AS $$
DECLARE
    v_cost DECIMAL;
BEGIN
    SELECT 
        SUM(oi.quantity * ifl.quantity * f.cost)
    INTO v_cost
    FROM order_item oi
    JOIN item_flower ifl ON oi.item_id = ifl.item_id
    JOIN flower f ON ifl.flower_id = f.flower_id;

    RETURN COALESCE(v_cost, 0);
END;
$$ LANGUAGE plpgsql;

-- Function: Calculate total profit
CREATE OR REPLACE FUNCTION fn_total_profit()
RETURNS DECIMAL AS $$
DECLARE
    v_revenue DECIMAL;
    v_cost DECIMAL;
BEGIN
    SELECT fn_total_revenue() INTO v_revenue;
    SELECT fn_total_cost() INTO v_cost;

    RETURN COALESCE(v_revenue, 0) - COALESCE(v_cost, 0);
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate total revenue with date filter
CREATE OR REPLACE FUNCTION fn_revenue_per_month(p_year INT, p_month INT)
RETURNS DECIMAL AS $$
DECLARE
    v_revenue DECIMAL;
BEGIN
    SELECT SUM(total_price)
    INTO v_revenue
    FROM "order"
    WHERE EXTRACT(YEAR FROM order_date) = p_year
      AND EXTRACT(MONTH FROM order_date) = p_month;

    RETURN COALESCE(v_revenue, 0);
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate total cost with date filter
CREATE OR REPLACE FUNCTION fn_cost_per_month(p_year INT, p_month INT)
RETURNS DECIMAL AS $$
DECLARE
    v_cost DECIMAL;
BEGIN
    SELECT
        SUM(oi.quantity * ifl.quantity * f.cost)
    INTO v_cost
    FROM order_item oi
    JOIN "order" o ON oi.order_id = o.order_id
    JOIN item_flower ifl ON oi.item_id = ifl.item_id
    JOIN flower f ON ifl.flower_id = f.flower_id
    WHERE EXTRACT(YEAR FROM o.order_date) = p_year
      AND EXTRACT(MONTH FROM o.order_date) = p_month;

    RETURN COALESCE(v_cost, 0);
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate total profit with date filter
CREATE OR REPLACE FUNCTION fn_profit_per_month(p_year INT, p_month INT)
RETURNS DECIMAL AS $$
DECLARE
    v_revenue DECIMAL;
    v_cost DECIMAL;
BEGIN
    SELECT fn_revenue_per_month(p_year, p_month) INTO v_revenue;
    SELECT fn_cost_per_month(p_year, p_month) INTO v_cost;

    RETURN COALESCE(v_revenue, 0) - COALESCE(v_cost, 0);
END;
$$ LANGUAGE plpgsql;




