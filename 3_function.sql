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

-- FUNCTIONS: Calculate average time spent by customer
CREATE OR REPLACE FUNCTION fn_avg_time_spent_by_customer(p_customer_id INT)
RETURNS INTERVAL AS $$
DECLARE
    v_avg INTERVAL;
BEGIN
    SELECT AVG(w.datetime_completed - w.created_at)
    INTO v_avg
    FROM work_order w
    JOIN "order" o ON w.order_id = o.order_id
    WHERE o.customer_id = p_customer_id
      AND w.datetime_completed IS NOT NULL;

    RETURN v_avg;
END;
$$ LANGUAGE plpgsql;


-- FUNCTIONS: Calculate total work done by customer
CREATE OR REPLACE FUNCTION fn_count_work_done_by_customer(p_customer_id INT)
RETURNS INT AS $$
DECLARE
    v_count INT;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM work_order w
    JOIN "order" o ON w.order_id = o.order_id
    WHERE o.customer_id = p_customer_id
      AND w.status = TRUE;  -- completed jobs only

    RETURN v_count;
END;
$$ LANGUAGE plpgsql;

-- FUNCTIONS: Calculate paticular month work done by customer 
CREATE OR REPLACE FUNCTION fn_count_work_done_by_customer(p_customer_id INT)
RETURNS INT AS $$
DECLARE
    v_count INT;
BEGIN
    SELECT COUNT(*)
    INTO v_count
    FROM work_order w
    JOIN "order" o ON w.order_id = o.order_id
    WHERE o.customer_id = p_customer_id
      AND w.status = TRUE;  -- completed jobs only

    RETURN v_count;
END;
$$ LANGUAGE plpgsql;

