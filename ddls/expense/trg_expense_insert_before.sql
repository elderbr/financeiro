DELIMITER $$
CREATE OR REPLACE TRIGGER trg_expense_insert_before
BEFORE INSERT ON tb_expense
FOR EACH ROW
BEGIN
    
    DECLARE is_subcategory INT;
    
    -- Busca por categoria e subcategoria correspondente
    SELECT COUNT(*) INTO is_subcategory
    FROM vw_category WHERE 
    ctg_id = NEW.category_id AND
    subctg_id = NEW.subcategory_id
    ;

    -- Se não houver correspondência, lança um erro
    IF is_subcategory = 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'A categoria e subcategoria não correspondem';
    END IF;
END;
$$
DELIMITER ;