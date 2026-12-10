CREATE OR REPLACE VIEW vw_income_fixed_history AS
	SELECT 
	fh.icmfxh_id, 
	icm_id, icm_value, icm_create_at,
	fx.*
	FROM tb_income_fixed_history fh
	INNER JOIN tb_income i ON i.icm_id = fh.income_id
	INNER JOIN vw_income_fixed fx ON fx.icmfx_id = fh.income_fixed_id;

SELECT * FROM vw_income_fixed_history;