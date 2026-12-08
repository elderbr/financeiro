CREATE VIEW vw_income_fixed AS
SELECT 
	icm.icmfx_id, icm.icmfx_value, icm.icmfx_day, 
    cat.icmctg_id, cat.icmctg_name,
    p.person_id, p.person_name,
    w.wallet_id, w.wallet_name, w.wallet_type    
FROM tb_income_fixed icm
INNER JOIN tb_income_category cat ON cat.icmctg_id = icm.income_category_id
INNER JOIN tb_person p ON p.person_id = icm.person_id
INNER JOIN tb_wallet w ON w.wallet_id = icm.wallet_id
;