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
AFTER INSERT OR UPDATE ON order_item
FOR EACH ROW
EXECUTE FUNCTION fn_update_order_total_trigger();
