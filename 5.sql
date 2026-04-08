DROP FUNCTION IF EXISTS divide_float;
DELIMITER //

CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN a / b;
END//

DELIMITER ;

#usage sample
SELECT
    id,
    order_id,
    product_id,
    quantity,
    divide_float(quantity, 2.0) AS quantity_divided
FROM order_details;