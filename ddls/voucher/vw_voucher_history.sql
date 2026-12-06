CREATE OR REPLACE VIEW vw_voucher_history AS
	SELECT 
    vchh_id, vchh_created_at, 
    COALESCE(vchh_value, 0.0) AS vchh_value, 
    COALESCE(vchh_used, 0.0) AS vchh_used, 
    w.wallet_id, wallet_name, wallet_type,
    p.person_id, p.person_name
    FROM tb_voucher_history vchh
	INNER JOIN tb_voucher vch ON vch.vch_id = vchh.vch_id
    INNER JOIN tb_wallet w ON w.wallet_id = vch.wallet_id
    INNER JOIN tb_person p ON p.person_id = w.person_id
    ORDER BY vchh_created_at
;

SELECT * FROM vw_voucher_history;