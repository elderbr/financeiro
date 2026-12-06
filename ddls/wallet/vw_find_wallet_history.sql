SELECT * FROM tb_wallet_history;

CREATE OR REPLACE VIEW vw_find_wallet_history AS
	SELECT 		        
        -- Carteira
		w.wallet_id, wallet_name,  COALESCE(wh_currency, 0) wh_currency, wh_date_at, wallet_type,
        -- Pessoa
        p.person_id, p.person_name
    FROM tb_wallet_history wh    
    INNER JOIN tb_wallet w ON w.wallet_id = wh.wallet_id
    INNER JOIN tb_person p ON p.person_id = w.person_id
    ORDER BY wh_date_at
;
SELECT * FROM vw_find_wallet_history
-- WHERE wallet_id = 2
;

-- Pesquisa histórico da carteira por mês e ano
CREATE OR REPLACE VIEW vw_find_wallet_history_sum AS
	WITH find AS (
		SELECT h.wallet_id, DATE_FORMAT(h.wh_date_at, '%Y-%m') AS wh_date_at, SUM(h.wh_currency) AS wh_currency 
		FROM tb_wallet_history h
		GROUP BY wallet_id, DATE_FORMAT(h.wh_date_at, '%Y-%m')
    )
    SELECT 
    -- Carteira
	w.wallet_id, wallet_name, wh_currency, wh_date_at, wallet_type
    FROM find f
    INNER JOIN tb_wallet w ON w.wallet_id = f.wallet_id
    ORDER BY wh_date_at
;
SELECT * FROM vw_find_wallet_history_sum;

SELECT 
f.wallet_id, MIN(f.wh_currency) minino, MAX(f.wh_currency) maximo
FROM vw_find_wallet_history_sum f
GROUP BY f.wallet_id
;
        



