DROP VIEW vw_find_debit_card;

CREATE OR REPLACE VIEW vw_find_debit_card  AS
	SELECT 
    -- Débito
    deb.dc_id, w.wallet_name, dc_date, dc_update_at, dc_value, dc_value_used,
    -- Configuração
    con.card_config_id, con.card_pix, con.card_pix_type, card_due_date,
    -- Conta
    con.wallet_id
    FROM tb_debit_card deb
    INNER JOIN tb_card_config con ON con.card_config_id = deb.card_config_id
	INNER JOIN tb_wallet w ON w.wallet_id = con.wallet_id
;
SELECT * FROM vw_find_debit_card;






