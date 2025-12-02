-- TRIGGER FUNCTION: Auto update whenever order_item is modified
CREATE OR REPLACE FUNCTION fn_update_order_total_trigger()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE "order"
    SET total_price = fn__order_total_price_by(NEW.order_id)
    WHERE order_id = NEW.order_id;

    RETURN NULL;
END;
$$ LANGUAGE plpgsql;

-- TRIGGER
CREATE TRIGGER trg_update_order_total
AFTER INSERT OR UPDATE ON order_item
FOR EACH ROW
EXECUTE FUNCTION fn_update_order_total_trigger();
