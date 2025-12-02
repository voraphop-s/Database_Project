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