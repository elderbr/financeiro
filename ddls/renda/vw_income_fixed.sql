CREATE OR REPLACE VIEW vw_income_fixed AS
	SELECT 
		icmfx_id, icmfx_value, icmfx_day, icmfx_create_at, icmfx_active, icmfx_type,
		-- Categoria
		income_category_id, icmctg_name,
		-- Pessoa
		ps.person_id, ps.person_name,
		-- Carteira
		wlt.wallet_id, wlt.wallet_name, wlt.wallet_type
		FROM tb_income_fixed fxd
		INNER JOIN tb_income_category ctg ON ctg.icmctg_id = fxd.income_category_id
		INNER JOIN tb_wallet wlt ON wlt.wallet_id = fxd.wallet_id
		INNER JOIN tb_person ps ON ps.person_id = fxd.person_id
        ORDER BY icmfx_create_at, icmfx_day
;

SELECT * FROM vw_income_fixed;