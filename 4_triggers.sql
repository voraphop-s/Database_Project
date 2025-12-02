-- TRIGGER FUNCTION: Auto update whenever order_item is modified
CREATE OR REPLACE FUNCTION fn_update_order_total_trigger()
RETURNS TRIGGER AS $$
DECLARE
    v_order_id INT;
BEGIN
    IF (TG_OP = 'DELETE') THEN
        v_order_id := OLD.order_id;
    ELSE
        v_order_id := NEW.order_id;
    END IF;

    UPDATE "order"
    SET total_price = fn__order_total_price_by(v_order_id)
    WHERE order_id = v_order_id;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- TRIGGER
CREATE TRIGGER trg_update_order_total
AFTER INSERT OR UPDATE OR DELETE ON order_item
FOR EACH ROW
EXECUTE FUNCTION fn_update_order_total_trigger();

-- TRIGGER FUNCTION: Auto update datetime_completed whenever workorder status is modified
CREATE OR REPLACE FUNCTION fn_workorder_status_update()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = TRUE AND OLD.status = FALSE THEN
        NEW.datetime_completed := NOW();
    END IF;

    IF NEW.status = FALSE AND OLD.status = TRUE THEN
        NEW.datetime_completed := NULL;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
-- TRIGGER
CREATE TRIGGER trg_workorder_status_update
BEFORE UPDATE ON work_order
FOR EACH ROW
EXECUTE FUNCTION fn_workorder_status_update();
