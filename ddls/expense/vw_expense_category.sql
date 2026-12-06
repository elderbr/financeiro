CREATE OR REPLACE VIEW vw_expense_category AS
    SELECT 
        exp.exp_id,
        exp.exp_description,
        exp.exp_value,
        exp.exp_type,
        exp.exp_created_at,
        ctg.ctg_id,
        ctg.ctg_name,
        subctg.subctg_id,
        subctg.subctg_name
    FROM tb_expense exp
    INNER JOIN tb_category ctg ON exp.category_id = ctg.ctg_id
    LEFT JOIN tb_subcategory subctg ON subctg.subctg_id = exp.subcategory_id
;

SELECT * FROM vw_expense_category;