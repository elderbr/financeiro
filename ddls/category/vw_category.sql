CREATE OR REPLACE VIEW vw_category AS
    SELECT 
        ctg.ctg_id,
        ctg.ctg_name,
        subctg.subctg_id,
        subctg.subctg_name
    FROM tb_category ctg
    LEFT JOIN tb_subcategory subctg ON subctg.ctg_id = ctg.ctg_id
;

SELECT * FROM vw_category;