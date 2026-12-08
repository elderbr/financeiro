CREATE OR REPLACE VIEW vw_expense_category AS
    SELECT 
        exp.exp_id,
        exp.exp_description,
        exp.exp_value,
        exp.exp_type,
        exp.exp_created_at,
        CONCAT(exp.installment_number, '/', exp.installment_total) AS installment_number,
        -- Gasto
        used.person_id AS person_id_used,
        used.person_name AS person_name_used,
        -- Categoria
        ctg.ctg_id,
        ctg.ctg_name,        
        -- Subcategoria
        subctg.subctg_id,
        subctg.subctg_name,
         -- Carteira
        w.wallet_id, w.wallet_name, w.wallet_type
    FROM tb_expense exp
    INNER JOIN tb_wallet w ON w.wallet_id = exp.wallet_id
    INNER JOIN tb_person used ON used.person_id = exp.used_person_id
    INNER JOIN tb_category ctg ON exp.category_id = ctg.ctg_id
    LEFT JOIN tb_subcategory subctg ON subctg.subctg_id = exp.subcategory_id
;

SELECT * FROM vw_expense_category;