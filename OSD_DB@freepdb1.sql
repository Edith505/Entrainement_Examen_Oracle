CREATE ROLE r_client_api;
GRANT CREATE SESSION, CREATE TABLE, CREATE SEQUENCE, CREATE VIEW TO r_client_api;

CREATE OR REPLACE PROCEDURE afficher_ventes IS
    cursor c_ventes IS
        SELECT product_name, quantity, unit_price
        FROM vw_ventes;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--------------------------');
    DBMS_OUTPUT.PUT_LINE('product | quantity | unit_price');
    DBMS_OUTPUT.PUT_LINE('--------------------------');
    
    FOR rec IN c_ventes LOOP
        DBMS_OUTPUT.PUT_LINE(rec.product_name || '|' || rec.quantity || '|' || rec.unit_price);
    END LOOP;
END afficher_ventes;
/

CREATE OR REPLACE FUNCTION total_product (
    p_product_name VARCHAR2
) RETURN NUMBER
IS
   v_quantity_total NUMBER := 0;
BEGIN
    SELECT SUM(quantity)
    INTO v_quantity_total
    FROM product p
    JOIN inventories i ON p.product_id = i.product_id
    WHERE p.p_product_name = product_name;
    
    IF v_quantity_total = 0 THEN
        DBMS_OUTPUT.PUT_LINE('Rupture de stock');
    ELSIF  v_quantity_total <= 400 THEN
        DBMS_OUTPUT.PUT_LINE('Quantité limitée');
    ELSE
        DBMS_OUTPUT.PUT_LINE('En stock');
    END IF;
   RETURN v_quantity_total;
   
END;
/